//
//  Product.swift
//  MyStore
//
//  Created by Yuangang Sheng on 31.03.26.
//

import Foundation

struct Product: Identifiable {
    let id: UUID
    let name: String
    let category: String
    let price: Double
    let imageName: String
    let isFavorite: Bool
    let rating: Double
}
