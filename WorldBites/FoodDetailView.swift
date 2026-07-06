//
//  FoodDetailView.swift
//  WorldBites
//
//  Created by Novita on 29/06/26.
//

import FoundationModels
import MapKit
import SwiftUI

struct FoodDetailView: View {
    @Environment(DataManager.self) var dataManager: DataManager
    let item: FoodItem
    let isFavoritingEnabled: Bool
    
    @State private var isElementVisible = false
    @State var session = LanguageModelSession(instructions: "Tell just the synopsis")
    @State var output = ""
    @State private var isLoadingHistory = false
    
    var body: some View {
        VStack(spacing: 8) {
            Image(item.name)
                .resizable()
                .scaledToFill()
            
            VStack(spacing: 8) {
                Text(item.name)
                    .font(.largeTitle.bold())
                Text(item.description)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }.padding(.horizontal, 24)
            
            if isElementVisible {
                HStack {
                    ForEach(1...item.rating, id: \.self) { number in
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        
                    }
                    if item.rating != 5 {
                        ForEach(1...(5 - item.rating), id: \.self) { number in
                            Image(systemName: "star.fill")
                                .foregroundColor(.gray)
                            
                        }
                    }
                }
            } else {
                Button("Reveal rating?") {
                    withAnimation(.bouncy(duration: 2)) {
                        isElementVisible.toggle()
                    }
                }
            }
            
            if SystemLanguageModel.default.isAvailable {
                Button("See history about this food?") {
                    Task {
                        isLoadingHistory = true
                        output = ""
                        do {
                            let response = try await session.respond(to: "Tell me the history of \(item.name)")
                            output = response.content
                        } catch {
                            output = error.localizedDescription
                        }
                        isLoadingHistory = false
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(isLoadingHistory)
                
                if isLoadingHistory {
                    ProgressView("Loading…")
                }
            } else {
                Text("Your phone isn't support SLM.")
            }
            
            VStack {
                ScrollView {
                    Text(output).padding(16)
                }
            }.padding(.horizontal, 24)
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .sensoryFeedback(.success, trigger: dataManager.isFavorite(item))
        .toolbar {
            if isFavoritingEnabled {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dataManager.toggleFavorite(item)
                    } label: {
                        Image(systemName: dataManager.isFavorite(item) ? "heart.fill" : "heart")
                            .foregroundStyle(dataManager.isFavorite(item) ? .red : .primary)
                            .accessibilityLabel(dataManager.isFavorite(item) ? "Remove from Favorites" : "Add to Favorites")
                    }
                }
            }
        }
    }
}
#Preview {
    FoodDetailView(
        item: FoodItem(
            name: "Nasi Goreng",
            description: "Fried rice with egg, vegetables, and sweet soy sauce.",
            rating: 3,
            latitude: -6.18,
            longitude: 106.83
        ),
        isFavoritingEnabled: false
    ).environment(DataManager())
}
