//
//  MainTabView.swift
//  AirBNB
//
//  Created by Sardar Tariq Aziz on 17/01/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView{
            ExploreView()
                .tabItem{Label("Explore", systemImage: "magnifyingglass") }
            
            WishlistView()
                .tabItem{Label("Wishlists", systemImage: "heart") }
            
            ProfileView()
                .tabItem{Label("Profile", systemImage: "person") }
        }
    }
}

#Preview {
    MainTabView()
}
