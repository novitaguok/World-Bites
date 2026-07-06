//
//  WorldBitesApp.swift
//  WorldBites
//
//  Created by Novita on 29/06/26.
//

import SwiftUI

@main
struct WorldBitesApp: App {
    @State var dataManager = DataManager()
    
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Home", systemImage: "house") {
                    HomeView()
                }
                Tab("Map", systemImage: "map") {
                    MapView()
                }
                Tab("Favorites", systemImage: "heart") {
                    FavoritesView()
                }
            }
        }.environment(dataManager)
    }
}
