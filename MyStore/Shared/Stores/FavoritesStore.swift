//
//  FavoritesStore.swift
//  MyStore
//
//  Created by Yuangang Sheng on 02.04.26.
//

import Foundation
import SwiftUI
import Combine

/// 收藏状态的唯一真相来源：
/// - 只维护 favoriteIDs
/// - 其他页面都通过它读写收藏状态
@MainActor
final class FavoritesStore: ObservableObject {
    
    @Published private(set) var favoriteIDs: Set<UUID> = []

    private let storageKey = "my_store_favorite_ids"
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        load()
    }

    func isFavorite(productID: UUID) -> Bool {
        favoriteIDs.contains(productID)
    }

    func toggleFavorite(productID: UUID) {
        if favoriteIDs.contains(productID) {
            favoriteIDs.remove(productID)
        } else {
            favoriteIDs.insert(productID)
        }
        save()
    }

    func removeFavorite(productID: UUID) {
        guard favoriteIDs.contains(productID) else { return }
        favoriteIDs.remove(productID)
        save()
    }

    private func load() {
        guard let rawIDs = userDefaults.array(forKey: storageKey) as? [String] else {
            favoriteIDs = []
            return
        }
        favoriteIDs = Set(rawIDs.compactMap(UUID.init(uuidString:)))
    }

    private func save() {
        let rawIDs = favoriteIDs.map(\.uuidString)
        userDefaults.set(rawIDs, forKey: storageKey)
    }
}
