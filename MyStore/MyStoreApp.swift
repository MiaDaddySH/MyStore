//
//  MyStoreApp.swift
//  MyStore
//
//  Created by Yuangang Sheng on 30.03.26.
//

import SwiftUI

@main
struct MyStoreApp: App {
    /// App 拥有并持有共享对象，用 @StateObject
    @StateObject private var favoritesStore = FavoritesStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(favoritesStore)
        }
    }
}
