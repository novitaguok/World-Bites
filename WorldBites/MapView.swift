//
//  MapView.swift
//  WorldBites
//
//  Created by Novita on 30/06/26.
//

import SwiftUI
import MapKit

struct MapView: View {
    @Environment(DataManager.self) var dataManager: DataManager

    var body: some View {
        NavigationStack {
            Map {
                ForEach(dataManager.food, id: \.self) { item in
                    Marker(item.name, coordinate: item.coordinate)
                }
            }
            .navigationTitle("Map")
        }
    }
}

#Preview {
//    MapView(latitude: -6.18, longitude: 106.83)
}
