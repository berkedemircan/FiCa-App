//
//  DetailScreen.swift
//  FiCaApp
//
//  Created by Berke Demircan on 21.09.2025.
//

import SwiftUI

struct DetailScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    var movie = Movie()
    
    var viewModel = DetailViewModel()
    
    @State var orderAmount = 1
    
    var body: some View {
        
        VStack() {
           
            
            
            AsyncImage(url: URL(string:"http://kasimadalan.pe.hu/movies/images/\(movie.image!)"))
                .scaledToFit()
                .frame(width:200,height:300)
                .padding(.top,10)
            
            
            
            Text(movie.name!)
                .font(.system(size:22,weight:.heavy))
                .foregroundColor(AppColors.white)
                .bold()
                .padding(.top,10)
                .padding(.bottom,20)
            
            HStack {
                
                Text(movie.category!)
                    .font(.subheadline)
                    .foregroundColor(AppColors.white)
                    .bold()
                    .padding(.leading,10)
                
                Spacer()
                
                Text("\(movie.rating!, specifier: "%.1f")/10 ")
                    .font(.subheadline)
                    .foregroundColor(AppColors.white)
                    .bold()
                    
                
                Image(systemName:"star.fill")
                    .foregroundColor(AppColors.starYellow)
                    .font(.system(size:14))
                    .padding(.trailing,10)
                
                
                
                }
            
            Text(movie.description!)
                .font(.system(size:16))
                .foregroundColor(AppColors.white)
                .padding(.top,10)
                .padding(.horizontal,10)
            
            
             
            Text("Director : \(movie.director!)")
                .frame(maxWidth:.infinity,alignment:.leading)
                .font(.subheadline)
                .foregroundColor(AppColors.white)
                .padding(.top,30)
                .padding(.horizontal,10)
            
            
            
            
            Button() {
                
                let amountToAdd = orderAmount > 0 ? orderAmount : 1
                
                Task{
                    
                    await viewModel.addCart(name: movie.name!, image: movie.image!, price: movie.price!, category: movie.category!, rating: movie.rating!, year: movie.year!, director: movie.director!, description: movie.description!, orderAmount: amountToAdd, userName: "berke_demircan")
                    
                    
                }
                
                dismiss()
                
                
                
                
                
            } label : {
                
                HStack {
                    
                    Text("Add : ")
                        .foregroundColor(.white)
                    
                    
                    
                    Picker("",selection: $orderAmount) {
                        
                        ForEach(1..<11) {i in
                            Text("\(i)").tag(i)
                        }
                        
                    }
                    .pickerStyle(.menu)
                    .labelsHidden()
                    .tint(AppColors.white)
                    
                }
                .padding(.horizontal,12)
                .padding(.vertical,8)
                .background(
                    RoundedRectangle(cornerRadius:12)
                        .fill(AppColors.appBackground)
                        .shadow(radius:4)
                )
                
                
                
                
                
                
               
                
                
                
                
                
                
                
            }
            .padding(.top,30)
            
            
            
            
            
            
            
        }
        .frame(maxWidth:.infinity,maxHeight:.infinity)
        .navigationBarBackButtonHidden(true)
        .background(AppColors.appBackground)
        .toolbar{
            
            
            ToolbarItem(placement:.navigationBarLeading) {
                
                Button{
                    
                    dismiss()
                }label:{
                    
                    HStack {
                        
                        Image(systemName:"arrow.backward")
                            .foregroundColor(AppColors.white)
                        
                        
                    }
                    
                }
                
                
            }
            
            
        }
        
        
        
    }
}

#Preview {
    DetailScreen()
}
