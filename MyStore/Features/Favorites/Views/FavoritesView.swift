//
//  FavoritesView.swift
//  MyStore
//
//  Created by Yuangang Sheng on 30.03.26.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject private var favoritesStore: FavoritesStore

    private var favoriteProducts: [Product] {
        mockProducts.filter { favoritesStore.isFavorite(productID: $0.id) }
    }

    var body: some View {
        Group {
            if favoriteProducts.isEmpty {
                ContentUnavailableView("No Favorites", systemImage: "heart.slash")
            } else {
                List(favoriteProducts) { product in
                    NavigationLink(value: product) {
                        ProductRow(
                            product: product,
                            showsCategory: true,
                            isFavorite: true,
                            onFavoriteTapped: {
                                favoritesStore.removeFavorite(productID: product.id)
                            }
                        )
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Favorites")
        .navigationDestination(for: Product.self) { product in
            ProductDetailView(product: product)
        }
    }
}
