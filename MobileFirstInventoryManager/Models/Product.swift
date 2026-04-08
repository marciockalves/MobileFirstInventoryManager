//
//  Product.swift
//  MobileFirstInventoryManager
//
//  Created by Marcio Alves da Costa on 01/04/26.
//

import Foundation
@preconcurrency import CoreGraphics
struct Product: Codable, Identifiable, Sendable, Hashable {
    var id: UUID?
    var name: String?
    var barcode: String?
    var price: Double?
    var stock_quantity: Int?
    var image_url: String?
    
    nonisolated init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(UUID.self, forKey: .id)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        barcode = try container.decodeIfPresent(String.self, forKey: .barcode)
        price = try container.decodeIfPresent(Double.self, forKey: .price)
        stock_quantity = try container.decodeIfPresent(Int.self, forKey: .stock_quantity)
        image_url = try container.decodeIfPresent(String.self, forKey: .image_url)
    }
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case barcode
        case price
        case stock_quantity
        case image_url
    }
}
