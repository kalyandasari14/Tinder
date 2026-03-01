//
//  MainTabBarview.swift
//  Tinder
//
//  Created by kalyan on 2/28/26.
//

import SwiftUI

struct MainTabBarView: View {
    var body: some View {
        TabView{
            Text("Swiping view")
                .tabItem{Image(systemName: "flame")}.tag(0)
            Text("Search")
                .tabItem{Image(systemName: "magnifyingglass")}.tag(1)
            Text("Inbox View")
                .tabItem{Image(systemName: "bubble")}.tag(2)
            Text("Profile View")
                .tabItem{
                    Image(systemName: "person")
                }.tag(3)
        }.tint(.primary)
    }
}

#Preview {
    MainTabBarView()
}
