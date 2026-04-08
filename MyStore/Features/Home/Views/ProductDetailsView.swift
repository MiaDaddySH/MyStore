//
//  ProductDetailsView.swift
//  MyStore
//
//  Created by Yuangang Sheng on 30.03.26.
//
import SwiftUI

struct ProductDetailView: View {
    let product: Product
    
    @EnvironmentObject private var favoritesStore: FavoritesStore
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                imageSection
                infoSection
                descriptionSection
            }
            .padding()
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    favoritesStore.toggleFavorite(productID: product.id)
                } label: {
                    Image(
                        systemName: favoritesStore.isFavorite(productID: product.id)
                        ? "heart.fill"
                        : "heart"
                    )
                    .foregroundStyle(.red)
                }
            }
        }
    }
}

private extension ProductDetailView {
    var imageSection: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.12))
                .frame(height: 240)
            
            Image(systemName: product.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundStyle(.gray)
        }
    }
    
    var infoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(product.name)
                .font(.title2)
                .fontWeight(.bold)
            
            Text("€\(product.price, specifier: "%.2f")")
                .font(.title3)
                .foregroundStyle(.blue)
            
            Text(product.category)
                .font(.subheadline)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.12))
                .clipShape(Capsule())
        }
    }
    
    var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Description")
                .font(.headline)
            
            Text(product.description)
                .font(.body)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(product: mockProducts[0])
    }
}
