//
//  HomeView.swift
//  MyStore
//
//  Created by Yuangang Sheng on 30.03.26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Home View")
                .font(.title)

            NavigationLink("Go to Detail") {
                ProductDetailsView()
            }
        }
        .navigationTitle("Home")
    }
}
