//
//  ProductListViewModel.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import SwiftUI


@Observable
class ProductListViewModel {
    var products: [Product] = []
    var isloading = false
    var currentPage = 1
    var totalPages = 1
    
    var sortBy = "name"
    var order = "asc"
    
    func loadProducts(reset: Bool = false) async {
        if reset {
            currentPage = 1
            products = []
        }
        
        guard !isloading && (currentPage <= totalPages || reset) else { return}
        
        isloading = true
        
        do {
            let response = try await APIService.shared.fetchProducts(
                page: currentPage,
                size: 20,
                sortBy: sortBy,
                
            )
            
            await MainActor.run{
                self.products.append(contentsOf: response.items)
                self.totalPages = response.pages
                self.currentPage += 1
                self.isloading = false
            }
        } catch {
            print("Erro ao carregar produtos: \(error)")
            isloading = false
        }
        
    }
    
    
}

