//
//  ProductRow.swift
//  MyStore
//
//  Created by Yuangang Sheng on 31.03.26.
//
import SwiftUI

struct ProductRow: View {
    let product: Product
    let showsCategory: Bool
    let isFavorite: Bool
    let onFavoriteTapped: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: product.imageName)
                .font(.system(size: 28))
                .frame(width: 50, height: 50)
                .background(Color.gray.opacity(0.12))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 6) {
                Text(product.name)
                    .font(.headline)

                if showsCategory {
                    Text(product.category)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.12))
                        .cornerRadius(8)
                }

                Text("⭐️ \(product.rating, specifier: "%.1f")")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(String(format: "€%.2f", product.price))
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }

            Spacer()

            Button(action: onFavoriteTapped) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(isFavorite ? .red : .gray)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ProductRow(
        product: mockProducts[0],
        showsCategory: true,
        isFavorite: true,
        onFavoriteTapped: {}
    ).padding()
}
