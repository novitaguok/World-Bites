//
//  FavoritesView.swift
//  WorldBites
//
//  Created by Novita on 01/07/26.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(DataManager.self) var dataManager: DataManager
    
    var favoriteFood: [FoodItem] {
        dataManager.food.filter(dataManager.isFavorite)
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if favoriteFood.isEmpty {
                    ContentUnavailableView("No Favorites", systemImage: "heart.slash", description: Text("Favorite foods will go here"))
                } else {
                    List(favoriteFood, id: \.self) { item in
                        NavigationLink(value: item) {
                            HStack(spacing: 12) {
                                Image(item.name)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 64, height: 64)
                                    .clipShape(.rect(cornerRadius: 16))
                                Text(item.name)
                            }
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                                dataManager.toggleFavorite(item)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                    .navigationDestination(for: FoodItem.self) { item in
                        FoodDetailView(item: item, isFavoritingEnabled: false)
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
        .environment(DataManager())
}
