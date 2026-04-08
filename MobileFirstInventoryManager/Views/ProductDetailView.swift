//
//  ProductDetailView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 03/04/26.
//

import SwiftUI

struct ProductDetailView: View {
    
    @ObservedObject var viewModel: ProductViewModel
    let product: Product
    
    @State private var showingEditSheet = false
    @State private var currentProduct: Product
    
    init(viewModel: ProductViewModel, product: Product) {
        self.product = product
        self._currentProduct = State(initialValue: product)
        self._showingEditSheet = State(initialValue: false)
        self.viewModel = viewModel
        
    }
    
    var body: some View {
        NavigationStack {
            List {
                
                    Section("Dados do Produto"){
                        Text(verbatim: "Nome: \(self.currentProduct.name ?? "N/A")")
                        Text(verbatim: "Preço: R$ \(String(format: "%.2f",  self.currentProduct.price ?? 0.0))")
                        Text(verbatim: "Estoque: \(self.currentProduct.stock_quantity ?? 0)")
                        
                    }
                    
                    if let urlString = product.image_url, let url = URL(string: urlString) {
                        Section("Imagem") {
                            AsyncImage(url: url){ image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(maxHeight: 300)
                        }
                    } else {
                        ContentUnavailableView( "Não foi possível carregar a imagem do produto",  systemImage: "questionmark.diamond")
                                               
                    }
                    
                }
                .toolbar {
                    Button(action: { showingEditSheet = true}) {
                        Image(systemName: "pencil")
                        
                    }
                }
                .navigationTitle("Resultado do Scan")
                .sheet(isPresented: $showingEditSheet) {
                    EditProductView(product: currentProduct) { updatedProduct in
                        APIService.shared.updateProduct(barcode: updatedProduct.barcode ?? "", updatedProduct: updatedProduct) { result in
                            switch result {
                            case .success(let savedProduct):
                                DispatchQueue.main.async{
                                    self.currentProduct = savedProduct
                                    self.showingEditSheet = false
                                    print("Objeto recebido do PUT: \(self.currentProduct.name ?? "Vazio")")
                                }
                            case .failure(let error):
                                print("Erro ao atualizar: \(error)")
                            }
                        }
                        
                    }
                }
               
            }
        }
       
        
    }



