//
//  cartMovie.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import Foundation

class cartMovie : Identifiable , Codable {
    
    
    var cartId : Int?
    
    var name : String?
    
    var image : String?
    
    var price : Int?
    
    var category : String?
    
    var rating : Double?
    
    var year : Int?
    
    var director : String?
    
    var orderAmount : Int?
    
    var userName : String?
    
    init() {
        
        
        
    }
    
    init(cartId:Int,name:String,image:String,price:Int,category:String,rating:Double,year:Int,director:String,orderAmount:Int,userName:String) {
        
        
        self.cartId = cartId
        
        self.name = name
        
        self.image = image
        
        self.price = price
        
        self.category = category
        
        self.rating = rating
        
        self.year = year
        
        self.director = director
        
        self.orderAmount = orderAmount
        
        self.userName = userName
        
        
        
        
    }
    
    
    
   
    
    
    
    
    
    
}
