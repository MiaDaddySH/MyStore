//
//  HomeViewModel.swift
//  MyStore
//
//  Created by Yuangang Sheng on 02.04.26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    enum ViewState: Equatable {
        case idle
        case loaded
        case empty
    }

    enum SortOption: String, CaseIterable {
        case featured
        case priceLowToHigh
        case priceHighToLow
        case nameAZ
    }

    @Published private(set) var viewState: ViewState = .idle
    @Published private(set) var allProducts: [Product] = mockProducts

    @Published var searchQuery: String = ""
    @Published var selectedCategory: String = "All"
    @Published var sortOption: SortOption = .featured
    
    var categories: [String] {
        ["All"] + Array(Set(allProducts.map(\.category))).sorted()
    }
    
    // 派生状态：不再存第二份真相
    var displayedProducts: [Product] {
        var result = allProducts.filter { product in
            let matchesCategory = selectedCategory == "All" || product.category == selectedCategory
            let matchesSearch =
                searchQuery.isEmpty ||
                product.name.localizedCaseInsensitiveContains(searchQuery) ||
                product.category.localizedCaseInsensitiveContains(searchQuery)
            return matchesCategory && matchesSearch
        }

        switch sortOption {
        case .featured:
            break
        case .priceLowToHigh:
                result.sort { $0.price < $1.price }
        case .priceHighToLow:
            result.sort { $0.price > $1.price }
        case .nameAZ:
            result.sort { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        }

        return result
        }

        func reload() {
            allProducts = mockProducts
            viewState = displayedProducts.isEmpty ? .empty : .loaded
        }
    }
