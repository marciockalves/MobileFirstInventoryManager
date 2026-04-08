//
//  APIConfig.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import Foundation

enum APIConfig {
    nonisolated static let host = "192.168.0.138"
    nonisolated static let port = "8000"
    
    nonisolated  static var baseURL: String {
        "http://\(host):\(port)/api/v1"
    }
}
