//
//  MainViewModel.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import Foundation



@MainActor
class MainViewModel : ObservableObject {
    
    
    private let repository = FiCaRepo()
    
    @Published var moviesList = [Movie]()
    
   
    
    func getMovies() async {
        
        do{
            
            moviesList = try await repository.getMovies()
            
        }catch{
            
            moviesList = [Movie]()
            
            
            
            
        }
        
    }
    
    
    
     
    
    
    
    
    
    
}
