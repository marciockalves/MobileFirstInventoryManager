//
//  APIConfig.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import Foundation
import SwiftUI

enum APIConfig {
    @AppStorage("server_host") static var host = "192.168.0.138"
    @AppStorage("server_port") static var port = "8000"
    
    nonisolated  static var baseURL: String {
        "http://\(host):\(port)/api/v1"
    }
}
