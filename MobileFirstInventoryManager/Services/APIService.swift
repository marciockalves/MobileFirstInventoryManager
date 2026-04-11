//
//  APIService.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import Foundation
import UIKit

enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
}

class APIService {
    static let shared = APIService()
    
    private let baseURL = APIConfig.baseURL
    
    nonisolated  func uploadProduct(name: String,
                       barcode: String,
                       price: Double,
                       stockQuantity: Int,
                       image: UIImage,
                       completion: @escaping (Result<Product, Error>) -> Void){
        
        guard let url = URL(string: "\(baseURL)/products/") else{
            completion(.failure(NetworkError.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let boundary = "Boundary-\(UUID().uuidString)"
        
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        let fileName = "\(barcode).jpg"
        let httpBody = createMultipartBody(binaryName: "file",
                                           image: image,
                                           filename: fileName,
                                           boundary: boundary,
                                           params: [
                                            "name": name,
                                            "barcode": barcode,
                                            "stock_quantity": String(stockQuantity),
                                            "price": String(price)
                                           ])
        
        request.httpBody = httpBody
        
        URLSession.shared.dataTask(with: request){ Data, response, Error in
            if let error = Error {
                completion(.failure(error))
                return
            }
            
            guard let data = Data else {
                completion(.failure(NetworkError.noData))
                return
            }
            
            do {
                let decodedProduct = try JSONDecoder().decode(Product.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(decodedProduct))
                }
                
                } catch {
                    print("Erro de decodificação: \(error)")
                    completion(.failure(error))
                }
            
        }.resume()
        
    }
    
    nonisolated func fetchProduct(barcode: String, completion: @escaping(Result<Product, Error>)-> Void){
        let urlString = "\(APIConfig.baseURL)/products/\(barcode)"
        
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {return}
            
            if let str = String(data: data, encoding: .utf8) {
                print("📦 JSON recebido do Fedora: \(str)")
            }
            
            do {
                let decoder = JSONDecoder()
                
                let product = try decoder.decode(Product.self, from: data)
                completion(.success(product))
            } catch{
                print("❌ Erro detalhado de decodificação: \(error)")
                completion(.failure(error))
            }
        }.resume()
         
        
    }
    
        
   nonisolated private func createMultipartBody(binaryName: String,
                                     image: UIImage,
                                     filename: String,
                                     boundary: String,
                                     params: [String: String]) -> Data {
        var body = Data()
        
        for(key, value) in params {
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
            body.append("\(value)\r\n")
        }
        
        if let imageData = image.jpegData(compressionQuality: 0.7) {
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"\(binaryName)\";filename=\"\(filename).jpg\"\r\n")
            body.append("Content-Type: image/jpg\r\n\r\n")
            body.append(imageData)
            body.append("\r\n")
        }
        
        body.append("--\(boundary)--\r\n")
        
        return body
        
        
    }
    
    nonisolated func updateProduct(barcode: String, updatedProduct: Product, completion: @escaping (Result<Product, Error>)-> Void){
        let urlString = "\(APIConfig.baseURL)/products/\(barcode)"
        
        guard let url = URL(string: urlString) else {return}
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-type")
        
        do{
            let jsonData =  try JSONEncoder().encode(updatedProduct)
            request.httpBody = jsonData
            
            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let data = data else {return}
                
                do {
                    let decoder = JSONDecoder()
                    let product = try decoder.decode(Product.self, from: data)
                    completion(.success(product))
                    
                } catch {
                    completion(.failure(error))
                }
            }.resume()
        } catch {
            completion(.failure(error))
        }
        
    }
    
    nonisolated func fetchProducts(page: Int, size: Int, sortBy: String, order: String, search: String?) async throws -> ProductPaginationResponse {
        var components = URLComponents(string: "\(APIConfig.baseURL)/products")!
        
        var listOfParameters: [URLQueryItem] = [
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "size", value: "\(size)"),
            URLQueryItem(name: "sort_by", value: sortBy),
            URLQueryItem(name: "order", value: order),
            
        ]
        
        if let term = search?.trimmingCharacters(in: .whitespacesAndNewlines), !term.isEmpty {
            listOfParameters.append(URLQueryItem(name: "search", value: term))
        }
        
        components.queryItems = listOfParameters
        
        guard let url = components.url else {throw URLError(.badURL)}
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ProductPaginationResponse.self, from: data)
        
    }
    
}
extension Data {
   nonisolated mutating func append(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
}
