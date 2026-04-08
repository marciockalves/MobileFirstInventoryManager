//
//  MainMenuView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 02/04/26.
//

import SwiftUI

struct MainMenuView: View {
    @StateObject private var viewModel = ProductViewModel()
    
    @State private var showScanner = false
    @State private var scannedCode = ""
    @State private var navigateToDetails = false
    
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Gerenciador de Estoque")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("O que você deseja fazer hoje?")
                    .font(.title)
                    .foregroundStyle(.secondary)
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            .padding(.top, 40)
            .navigationDestination(item: $viewModel.selectedProduct) { product in
                
                ProductDetailView( viewModel: viewModel, product: product)
                
            }
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                NavigationLink(destination: ContentView()) {
                    MenuCard(title: "Cadastrar", icon: "plus.circle.fill", color: .blue)
                }
                
                NavigationLink(destination: ProductListView()) {
                    MenuCard(title: "Listar Itens", icon: "list.bullet.rectangle.fill", color: .green)
                }
                
                
                Button(action: {
                    scannedCode = ""
                    showScanner = true
                } ) {
                    MenuCard(title: "Escanear", icon: "barcode.viewfinder", color: .orange)
                    
                }
                
                NavigationLink(destination: Text("Configurações da API em breve...")) {
                    MenuCard(title: "Ajustes", icon: "gearshape.fill", color: .gray)
                }
            }
            .padding()
            Spacer()
            
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Estoque Menu")
        .sheet(isPresented: $showScanner){
            BarcodeScanner(scannedCode: $scannedCode)
        }
        .onChange(of: scannedCode){ oldValue, newValue in
            if !scannedCode.isEmpty {
                print("Buscando no Fedorea o código: \(scannedCode)")
                
                viewModel.searchProductByBarCode(code: newValue)
                navigateToDetails = true
            }
            
        }
        
        
    }
       
}


struct MenuCard: View {
    var title: String
    var icon: String
    var color: Color
    
    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(color)
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 150)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 5)
    }
}

#Preview {
    MainMenuView()
}

