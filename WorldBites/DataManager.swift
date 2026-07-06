//
//  DataManager.swift
//  WorldBites
//
//  Created by Novita on 30/06/26.
//

import Foundation

@Observable
class DataManager {
    var food = [FoodItem]()
    var favoriteFood = [String]()
    
    init() {
        if let url = Bundle.main.url(forResource: "world-bites", withExtension: "json") {
            if let data = try? Data(contentsOf: url) {
                if let decodedFood = try? JSONDecoder().decode([FoodItem].self, from: data) {
                    food = decodedFood
                }
            }
        }
        
        favoriteFood = UserDefaults.standard.stringArray(forKey: "favoriteFood") ?? []
    }
    
    func isFavorite(_ food: FoodItem) -> Bool {
        favoriteFood.contains(food.name)
    }
    
    func toggleFavorite(_ food: FoodItem) {
        if isFavorite(food) {
            favoriteFood.removeAll { name in
                food.name == name
            }
        } else {
            favoriteFood.append(food.name)
        }
        
        UserDefaults.standard.set(favoriteFood, forKey: "favoriteFood")
    }
}
