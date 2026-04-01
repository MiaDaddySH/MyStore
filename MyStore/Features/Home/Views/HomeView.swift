//
//  HomeView.swift
//  MyStore
//
//  Created by Yuangang Sheng on 30.03.26.
//

import SwiftUI

struct HomeView: View {
    @State private var searchText: String = ""
    @State private var selectedCategory: String = "All"
    
    private let categories: [String] = [
        "All",
        "Electronics",
        "Home",
        "Sports",
        "Accessories",
        "Bags",
        "Office"
    ]

    private var filteredProducts: [Product] {
        mockProducts.filter { product in
            let matchesCategory =
                selectedCategory == "All" || product.category == selectedCategory

            let matchesSearch =
                searchText.isEmpty ||
                product.name.localizedCaseInsensitiveContains(searchText) ||
                product.category.localizedCaseInsensitiveContains(searchText)

            return matchesCategory && matchesSearch
        }
    }
    
    
    private var emptyStateView: some View {
        VStack(spacing: 12) {
            Spacer()

            Image(systemName: "magnifyingglass")
                .font(.system(size: 40))
                .foregroundStyle(.gray)

            Text("No products found")
                .font(.headline)

            Text("Try another keyword")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer()
        }
    }
    
    
    var body: some View {
        NavigationStack {
            VStack {
                categorySection
                if filteredProducts.isEmpty {
                    emptyStateView
                } else {
                    productListSection
                }
            }
            .navigationTitle("Home")
            .searchable(text: $searchText, prompt: "Search products")
            .navigationDestination(for: Product.self) { product in
                ProductDetailView(product: product)
            }
        }
    }
}

private extension HomeView {
    var categorySection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    Button {
                        selectedCategory = category
                    } label: {
                        Text(category)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                selectedCategory == category
                                ? Color.blue.opacity(0.18)
                                : Color.gray.opacity(0.12)
                            )
                            .foregroundStyle(
                                selectedCategory == category
                                ? Color.blue
                                : Color.primary
                            )
                            .cornerRadius(10)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
    }
    
    var productListSection: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(filteredProducts) { product in
                    NavigationLink(value: product) {
                        ProductRow(product: product, showsCategory: true)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.bottom)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
