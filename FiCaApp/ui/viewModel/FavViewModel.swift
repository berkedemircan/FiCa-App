//
//  FavViewModel.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import Foundation






@MainActor
class FavViewModel : ObservableObject {
    
    @Published var favorites  : [Movie] = []
    
    private let favoritesKey = "favorites"
    
    func toggleFavorite(movie:Movie) {
        if favorites.contains(where : { $0.id == movie.id}) {
            
            favorites.removeAll{ $0.id == movie.id}
            
            
        }else {
            
            favorites.append(movie)
            
            
        }
        
        saveFavorites()
        
        
    }
    
    
    func isFavorite(movie:Movie) -> Bool {
        
        favorites.contains(where : { $0.id == movie.id})
        
    }
    
    private func saveFavorites() {
        
        if let data = try? JSONEncoder().encode(favorites) {
            
            UserDefaults.standard.set(data,forKey: favoritesKey)
            
        }
    }
    
    
    
    
    func loadFavorites() {
        
        if let data = UserDefaults.standard.data(forKey: favoritesKey),
           let decoded = try? JSONDecoder().decode([Movie].self,from:data) {
            
            favorites = decoded
        }
        
        
        
    }
    
    
    
}


