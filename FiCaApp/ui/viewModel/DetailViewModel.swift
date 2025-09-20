//
//  DetailViewModel.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import Foundation

@MainActor

class DetailViewModel {
    
   
    
    private let repository = FiCaRepo()
    
    
    func addCart(name:String,image:String,price:Int,category:String,rating:Double,year:Int,director:String,description:String,orderAmount:Int,userName:String) async {
        
      
 
        
        do{
            
           
            try await repository.addCart(name:name,image:image,price:price,category:category,rating:rating,year:year,director:director,description:description,orderAmount:orderAmount,userName:userName)
            
            
        }catch{
            
            //Error Coding
            
            
            
        }
        
        
    }
        
        
     
     
    
    
    
    
    
    
    
}
