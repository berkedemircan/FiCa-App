//
//  FiCaRepo.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import Foundation

class FiCaRepo {
    
    
    private let baseUrl = "http://kasimadalan.pe.hu/movies/"
    
    func getMovies() async throws -> [Movie] {
        
        let apiUrl = "\(baseUrl)getAllMovies.php"
        
        guard let url = URL(string:apiUrl) else {
            
            throw URLError(.badURL)
            
        }
        
        let (data,_) = try await URLSession.shared.data(from: url)
        let MovieResponse = try JSONDecoder().decode(MovieResponse.self,from:data)
        return MovieResponse.movies!
        
        
        
        
        
    }
    
    func addCart(name:String,image:String,price:Int,category:String,rating:Double,year:Int,director:String,description:String,orderAmount:Int,userName:String) async throws {
        
        let apiUrl = "\(baseUrl)insertMovie.php"
        
        guard let url = URL(string:apiUrl) else {
            
            throw URLError(.badURL)
            
        }
        
        var request = URLRequest(url:url)
        request.httpMethod = "POST"
        
        let postString = "name=\(name)&image=\(image)&price=\(price)&category=\(category)&rating=\(rating)&year=\(year)&director=\(director)&description=\(description)&orderAmount=\(orderAmount)&userName=\(userName)"
        request.httpBody = postString.data(using:.utf8)
        
        let (data,_) = try await URLSession.shared.data(for : request)
        
        let crudResponse = try JSONDecoder().decode(CRUDResponse.self,from:data)
        
        print("Response: \(crudResponse.success!)-\(crudResponse.message!)")
        
        
        
        
        
    }
    
    
    func loadCartMovies(userName:String) async throws -> [cartMovie] {
        
        let apiUrl = "\(baseUrl)getMovieCart.php"
        
        guard let url = URL(string:apiUrl) else {
            
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url:url)
        request.httpMethod = "POST"
        
        let postString = "userName=\(userName)"
        request.httpBody = postString.data(using:.utf8)
        
        
        let (data,_) = try await URLSession.shared.data(for : request)
        
        let response = try JSONDecoder().decode(CartMovieResponse.self, from: data)
        
        let movies = response.movie_cart!
        
        
        
        let uniqueMovies = Dictionary(grouping: movies, by: { ($0.name ?? "") + ($0.userName ?? "") })
                .map { _, values -> cartMovie in
                    var first = values.first!
                    first.orderAmount = values.reduce(0) { $0 + ($1.orderAmount ?? 0) }
                    return first
                }
            
            return uniqueMovies
        
        
        
        
        
        
    
        
        
        
    }
    
    
    func deleteMovie(cartId:Int,userName:String) async throws {
        
        
        
        let apiUrl = "\(baseUrl)deleteMovie.php"
        
        guard let url = URL(string:apiUrl) else {
            
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url:url)
        request.httpMethod = "POST"
        
        let postString = "cartId=\(cartId)&userName=\(userName)"
        request.httpBody = postString.data(using:.utf8)
        
        let (data,_) = try await URLSession.shared.data(for : request)
        
        let crudResponse = try JSONDecoder().decode(CRUDResponse.self,from:data)
        
        print("Response:\(crudResponse.success!)-\(crudResponse.message!)")
        
        
        
        
        
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}
