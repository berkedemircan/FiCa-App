//
//  CartViewModel.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import Foundation

@MainActor

class CartViewModel : ObservableObject {
    
    private let repository = FiCaRepo()
    
    @Published var cartMovies = [cartMovie]()
    
    
    
    var totalPrice: Int {
        cartMovies.reduce(0) { result, item in
            result + ((item.price ?? 0) * (item.orderAmount ?? 0))
        }
    }
    
    func loadCartMovies(userName:String) async {
        
        do{
            
            let movies = try await repository.loadCartMovies(userName: userName)
            
            self.cartMovies = movies
            print("Movies in Cart: \(movies.count)")
            
            
            
        }catch{
            
            print("No movie in cart !")
            
        }
        
        
        
        
    }
    
    func deleteMovie(cartId:Int,userName:String) async {
        
        do{
            
        
            
            try await repository.deleteMovie(cartId: cartId , userName: userName)
            
            await MainActor.run {
                        self.cartMovies.removeAll { $0.cartId == cartId }
                    }
             
             
            
            await loadCartMovies(userName: userName)
            
            
            
            
            
            
        }catch{
            
            
            
        }
        
        
    }
    
   
    
    
    
    
    
    
    
    
}
