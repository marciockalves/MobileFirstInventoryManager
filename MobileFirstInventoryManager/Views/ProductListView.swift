//
//  ProductListView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import SwiftUI

struct ProductListView: View {
    @State private var viewModel = ProductListViewModel()
       
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.products){ product in
                        ProductRow(product: product)
                            .onAppear {
                                if product == viewModel.products.last {
                                    Task {
                                        await viewModel.loadProducts()
                                    }
                                }
                            }
                    }
                    if viewModel.isloading {
                        ProgressView()
                            .padding()
                    }
                }
                .padding()
                
            }
            .navigationTitle("Inventário")
            
            .toolbar {ProductListToolbar(viewModel: viewModel)}
            .task { reload()}
            .refreshable {
                reload()
            }
            .onChange(of: viewModel.sortBy) { reload()}
            .onChange(of: viewModel.order) { reload()}
          
            }
        }
    
    private func reload() {
            Task {
                await viewModel.loadProducts(reset: true)
            }
        }
}
