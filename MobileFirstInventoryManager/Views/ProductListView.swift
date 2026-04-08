//
//  ProductListView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import SwiftUI

struct ProductListView: View {
    @State private var viewModel = ProductListViewModel()
    @State private var searchText = ""
    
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
            .searchable(text: $searchText, prompt: "Buscar no Fedora ...")
            .toolbar {
                ProductListToolbar(viewModel: viewModel)
            }
            .task {
                await viewModel.loadProducts(reset: true)
            }
            .refreshable {
                await viewModel.loadProducts(reset: true)
            }
            .onChange(of: viewModel.sortBy){
                Task {
                    await viewModel.loadProducts(reset: true)
                }
            }
            .onChange(of: viewModel.order){
                Task {
                    await viewModel.loadProducts(reset: true)
                }
            }
        }
    }
}
