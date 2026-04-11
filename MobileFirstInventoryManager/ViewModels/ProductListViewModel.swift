//
//  ProductListViewModel.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import SwiftUI


@Observable
class ProductListViewModel {
    var searchText = ""
    var products: [Product] = []
    var isloading = false
    var currentPage = 1
    var totalPages = 1
    
    var sortBy = "name"
    var order = "asc"
  
    private var searchTask: Task<Void, Never>? = nil
    
    func loadProducts(reset: Bool = false) async {
        if reset {
            searchTask?.cancel()
            currentPage = 1
           // products = []
        }
        
        guard !isloading && (currentPage <= totalPages || reset) else { return}
        
        isloading = true
        
        print("order: \(order)")
        
        do {
            let response = try await APIService.shared.fetchProducts(
                page: currentPage,
                size: 20,
                sortBy: sortBy,
                order: order,
                search: searchText
                
            )
            
            await MainActor.run{
                if reset {
                    self.products = response.items
                } else {
                    self.products.append(contentsOf: response.items)
                }
                self.totalPages = response.pages
                self.currentPage += 1
                self.isloading = false
            }
        } catch {
            print("Erro ao carregar produtos: \(error)")
            isloading = false
        }
        
    }
    
    func loadProductsWithDevounce() async {
        searchTask?.cancel()
        
        searchTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            
            if Task.isCancelled{return}
            
            await loadProducts(reset: true)
        }
    }
    
}

