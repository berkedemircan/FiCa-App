//
//  MovieItem.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import Foundation
import SwiftUI


struct MovieItem : View {
    
    var movie = Movie()
    
    @ObservedObject var favViewModel : FavViewModel
    
    var body : some View {
        
        
        HStack(spacing:20) {
            
            AsyncImage(url: URL(string:"http://kasimadalan.pe.hu/movies/images/\(movie.image!)"))
                    .scaledToFit()
                    .frame(width:100,height:150)
                    .padding(.leading,60)
                    .shadow(radius:12)
                    
                    
                    
                    
                    
                    
            
            
                    
            
            
            VStack(alignment: .leading) {
                
                
                    
                    
                    
                    
                    Text(movie.name!)
                        .font(.system(size:18,weight: .heavy))
                        .foregroundColor(AppColors.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                    
                    
                    Text(movie.category!)
                        .font(.subheadline)
                        .foregroundColor(AppColors.white)
                        .lineLimit(1)
                        .padding(.vertical,15)
                        
                    
                    
                    HStack(spacing:4) {
                        
                        Image(systemName:"star.fill")
                            .foregroundColor(AppColors.starYellow)
                            .font(.system(size:14))
                        
                        
                        Text("\(movie.rating!, specifier: "%.1f")/10 ")
                            .font(.subheadline)
                            .foregroundColor(AppColors.white)
                            .lineLimit(1)
                            .padding(.vertical,15)
                            
                        
                        
                        
                      
                        
                    }
                
                
                HStack {
                    
                    Spacer()
                    
                    Button{
                        
                        favViewModel.toggleFavorite(movie: movie)
                        
                        
                    }label : {
                        
                        Image(systemName: favViewModel.isFavorite(movie:movie) ? "heart.fill" : "heart")
                            .foregroundColor(favViewModel.isFavorite(movie:movie) ? AppColors.favIconColor : AppColors.white)
                            .font(.system(size:24,weight:.bold))
                            .padding()
                        
                        
                    }
                    
                    
                    
                }
                
                
                
                
                Spacer()
                
                HStack(alignment:.bottom) {
                    Spacer()
                    
                    Text("\(movie.price!) $")
                        .foregroundColor(AppColors.white)
                        .font(.system(size:28,weight:.bold))
                        .padding(.trailing,10)
                        
                    
                    
                }
                
                    
                                    
                
                
                
                
            }
            .padding(.leading,50)
            .padding(.vertical,20)
            
            
            
            
        }
        .frame(maxWidth:.infinity, alignment: .leading)
        .frame(height:330)
        .background(AppColors.appBackground)
        .cornerRadius(8)
        
        
        
        
        
        
    }
    
    
    
}
