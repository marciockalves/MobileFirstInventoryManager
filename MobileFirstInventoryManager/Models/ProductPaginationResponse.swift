//
//  ProductPaginationResponse.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 07/04/26.
//

import Foundation
struct ProductPaginationResponse: Codable {
    let items: [Product]
    let total: Int
    let page: Int
    let size: Int
    let pages: Int
}
