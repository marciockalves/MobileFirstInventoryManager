//
//  ProductFormView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import SwiftUI

struct ProductFormView: View {
    @StateObject var viewModel = ProductViewModel()
    @State private var showImagePicker = false
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Informações Básicas"){
                    TextField("Nome do Produto", text: $viewModel.name)
                    TextField("Código de Barras", text: $viewModel.barcode)
                    
                    Button("Gerar Código Interno"){
                        viewModel.generateInternalBarcode()
                    }
                    .buttonStyle(.borderless)
                }
                Section("Preço e Estoque"){
                    TextField("Preço", text: $viewModel.price)
                        .keyboardType(.decimalPad)
                    Stepper("Estoque: \(viewModel.stockQuantity)", value: $viewModel.stockQuantity, in: 0...999)
                }
                
                Section("Foto do Produto"){
                    if let image = viewModel.productimage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame( height: 200)
                    }
                    
                    Button(action: { showImagePicker = true}){
                        Label("Tirar Foto", systemImage: "camera")
                    }
                }
                
                Button( action: {
                    viewModel.CreateProduct()
                }){
                    if viewModel.isLoading {
                        ProgressView()
                    } else{
                        Text("Cadastrar Produto")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)
            }
            .navigationTitle("Novo Produto")
            .sheet(isPresented: $showImagePicker){
                ImagePicker(image: $viewModel.productimage)
            }
            .alert("Aviso", isPresented: .constant(viewModel.errorMessage != nil)){
                Button("OK"){ viewModel.errorMessage = nil}
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
        
    }
}


