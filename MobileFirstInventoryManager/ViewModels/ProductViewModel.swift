//
//  ProductViewModel.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import Foundation
import UIKit
internal import Combine


class ProductViewModel: ObservableObject {
    
    @Published var name: String = ""
    @Published var barcode: String = ""
    @Published var price: String = ""
    @Published var stockQuantity: Int = 0
    @Published var productimage: UIImage? = nil
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var successMessage: String? = nil
    
    @Published var selectedProduct: Product? = nil
    
    
    private let baseURL = "\(APIConfig.baseURL)/products/"
    
    func generateInternalBarcode(){
        let  timestamp = Int(Date().timeIntervalSince1970)
        self.barcode = "\(timestamp)"
        
    }
    
    func CreateProduct(){
        let priceNormalized = price.replacingOccurrences(of: ",", with: ".")
        
        guard !name.isEmpty,
              !barcode.isEmpty,
              let image = productimage,
              let parsedPrice = Double(priceNormalized)
                             
        else {
            self.errorMessage = "Preencha todos os campos e tire a foto do produto."
            return
            
        }
        self.isLoading = true
        self.errorMessage = ""
        
        APIService.shared.uploadProduct(name: name, barcode: barcode, price: parsedPrice,stockQuantity: stockQuantity ,image: image){ result in
            DispatchQueue.main.async {
                self.isLoading=false
                
                switch result {
                    
                case .success(let newProduct):
                    self.successMessage = "Produto \(newProduct.name ?? "Nulo") cadastrado com sucesso!"
                    self.clearFields()
                    
                case .failure(let error):
                    self.errorMessage = "Erro ao salvar: \(error.localizedDescription)"
                    
                    
                }
            }
        }
        print("Enviando produto: \(name), Barcode: \(barcode), Imagem: \(image.size)")
        
    }
    
    func searchProductByBarCode(code : String){
        self.isLoading = true
        self.barcode = code
        self.errorMessage = nil
        self.selectedProduct = nil
        
        print("🔎 DEBUG: Tentando buscar o código [\(code)] no servidor...")
        
        APIService.shared.fetchProduct(barcode: barcode){ result in
            DispatchQueue.main.async {
                self.isLoading = false
                
                switch result {
                    
                case .success(let product):
                    self.selectedProduct = product
                    print("✅ SUCESSO: Produto '\(product.name ?? "Nulo")' recebido.")
                    DispatchQueue.main.async {
                        self.selectedProduct = product
                    }
                    
                case .failure(let error):
                    self.errorMessage = "Produto não encontrado ou erro de conexão"
                    print("❌ Erro na busca: \(error.localizedDescription)")
                    print("❌ Erro na busca: \(error.localizedDescription)")
                    print("❌ Erro na busca: \(error.localizedDescription)")
                }
            }
            
        }
        
    }
      
    private func clearFields(){
        self.name = ""
        self.barcode = ""
        self.price = ""
        self.stockQuantity = 0
        self.productimage = nil
        
    }
    
    
}

