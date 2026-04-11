//
//  ProductListToolbar.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 08/04/26.
//

import Foundation
import SwiftUI

struct ProductListToolbar: ToolbarContent {
    
    var viewModel: ProductListViewModel
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                Section("Ordernar por") {
                    sortButton(title: "nome", icon: "textformat", tag: "name")
                    sortButton(title: "Preço", icon: "dollarsign.circle", tag: "price")
                    sortButton(title: "Estoque", icon: "box.truck", tag: "stock_quantity")
                }
                Section("Ordernar por") {
                    orderButton(title: "Crescent", icon: "arrow.up", tag: "asc")
                    orderButton(title: "Decrescent", icon: "arrow.down", tag: "desc")
                }
            }  label: {
                Image(systemName: "line.3.horizontal.decrease.circle")
            }
        }
    }
    
    @ViewBuilder
    private func sortButton(title: String, icon: String, tag: String) -> some View {
        Button { viewModel.sortBy = tag} label: {
            Label(title, systemImage: icon)
            if viewModel.sortBy == tag {
                Image(systemName: "checkmark")
            }
        }
        
    }
    
    @ViewBuilder
    private func orderButton(title: String, icon: String, tag: String) -> some View {
        Button { viewModel.order = tag} label :{
            Label(title, systemImage: icon)
            if viewModel.order == tag {
                Image(systemName: "checkmark")
            }
        }
    }
    
}
