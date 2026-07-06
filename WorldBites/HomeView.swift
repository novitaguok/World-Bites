//
//  ContentView.swift
//  WorldBites
//
//  Created by Novita on 29/06/26.
//

import MapKit
import SwiftUI

struct FoodItem : Hashable, Codable {
    let name: String
    let description: String
    let rating: Int
    let latitude: Double
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    var mapRegion: MKCoordinateRegion {
        MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
        )
    }
}

struct HomeView: View {
    @Environment(DataManager.self) var dataManager: DataManager
    @State private var searchText = ""
    
    var filteredItems: [FoodItem] {
        if searchText.isEmpty {
            return dataManager.food
        } else {
            return dataManager.food.filter { item in
                item.name.localizedStandardContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredItems, id: \.self) { item in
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
            }
            .navigationTitle("World Bites")
            .navigationDestination(for: FoodItem.self) { item in
                FoodDetailView(item: item, isFavoritingEnabled: true)
            }
            .searchable(text: $searchText)
        }
    }
}

#Preview {
    HomeView()
        .environment(DataManager())
}
