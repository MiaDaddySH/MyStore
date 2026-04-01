//
//  Product.swift
//  MyStore
//
//  Created by Yuangang Sheng on 31.03.26.
//

import Foundation

struct Product: Identifiable, Hashable {
    let id: UUID
    let name: String
    let category: String
    let description: String
    let price: Double
    let imageName: String
    let isFavorite: Bool
    let rating: Double
    
    var formattedPrice: String {
        String(format: "€%.2f", price)
    }
}
