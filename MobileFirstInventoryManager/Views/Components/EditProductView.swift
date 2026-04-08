//
//  EditProductView.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 05/04/26.
//

import SwiftUI

struct EditProductView: View {
    @Environment(\.dismiss) var dismiss
    let product: Product
    let onSave: (Product) -> Void
    
    @State private var name: String
    @State private var price: String
    @State private var stock: String
    
    init(product: Product, onSave: @escaping (Product) -> Void) {
        self.product = product
        self.onSave = onSave
        
        _name = State(initialValue: product.name ?? "")
        _price = State(initialValue: String(format: "%.2f", product.price ?? 0.0))
        _stock = State(initialValue: "\(product.stock_quantity ?? 0)")
                      
    }
    
    var body: some View {
        NavigationStack{
            Form {
                Section("Informações Principais"){
                    TextField("Nome do produto", text: $name)
                    TextField("Preço", text: $price)
                        .keyboardType(.decimalPad)
                    TextField("Estoque", text: $stock)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Editar Produto")
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        
                        var updated = product
                        updated.name = name
                        
                       if let convertedValue = price.toDouble {
                            updated.price = convertedValue
                           print("✅ Sucesso na conversão: \(convertedValue)")
                       } else {
                           print("❌ Falha? '\(price)' não é um número.")
                       }
                       
                        updated.stock_quantity = Int(stock)
                        
                        onSave(updated)
                        dismiss()
                    }
                }
            }
        }
    }
}

extension String {
    
    var toDouble: Double? {
        let cleaned = self.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if let directDouble = Double(cleaned) {
            return directDouble
        }
        
        let formatter = NumberFormatter()
        formatter.decimalSeparator = ","
        
        if let number = formatter.number(from: cleaned) {
            return number.doubleValue
        }
        
        let forcedClean = cleaned.replacingOccurrences(of: ",", with: ".")
        return Double(forcedClean)
        
        
        
        
    }
}
