//
//  ProductRow.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import SwiftUI

struct ProductRow: View {
    let product: Product
    
    var body: some View {
       HStack {
            ZStack {
               Circle()
                    .fill(product.stock_quantity ?? 0 > 5 ? Color.blue.opacity(0.1) : Color.red.opacity(0.1))
                    .frame(width: 50, height: 50)
                Image(systemName: "box.truck")
                    .foregroundColor(product.stock_quantity ?? 0 > 5 ? .blue : .red)
           }
           
           VStack(alignment: .leading, spacing: 4) {
               Text(product.name ?? "Produto sem nome")
                   .font(.headline)
                   .foregroundColor(.primary)
               
               Text("SKU: \(product.barcode ?? "----")")
               
           }
           Spacer()
           
           VStack(alignment: .trailing, spacing: 4) {
               Text((product.price ?? 0.0).formatted(.currency(code: "BRL")))
                   .font(.body.bold())
                   .foregroundColor(.primary)
               
               HStack(spacing: 4) {
                   Text("\(product.stock_quantity ?? 0)")
                   Text("unid.")
               }
               .font(.footnote)
               .padding(.horizontal, 8)
               .padding(.vertical, 2)
               .background(product.stock_quantity ?? 0 > 5 ? Color.gray.opacity(0.1) : Color.red.opacity(0.2))
               .cornerRadius(4)
           }
        }
       .padding()
       .background(Color(.secondarySystemBackground))
       .cornerRadius(12)
       .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}

