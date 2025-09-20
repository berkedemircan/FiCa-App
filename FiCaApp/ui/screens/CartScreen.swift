//
//  CartScreen.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import SwiftUI

struct CartScreen: View {
    
    @StateObject  var viewModel = CartViewModel()
    
    var body: some View {
        
        
        
            
            VStack {
                
                if viewModel.cartMovies.isEmpty {
                    
                    Text("No movie in Cart")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(AppColors.white)
                    
                }else {
                    
                    
                    
                    
                    List{
                        
                        ForEach(viewModel.cartMovies) { movie in
                            
                            HStack(spacing:16){
                                
                                AsyncImage(url: URL(string:"http://kasimadalan.pe.hu/movies/images/\(movie.image ?? "")")) { image in
                                    image.resizable()
                                         .aspectRatio(contentMode: .fit)
                                } placeholder: {
                                    Color.gray.opacity(0.3)
                                }
                                .frame(width: 50, height: 75)
                              
                                
                                VStack(alignment:.leading,spacing:6) {
                                    
                                    HStack{
                                        
                                        Text(movie.name!)
                                            .font(.headline)
                                            .foregroundColor(AppColors.white)
                                            .lineLimit(1)
                                            .padding(.bottom,10)
                                        
                                        Spacer()
                                        
                                        Button{
                                            
                                            Task{
                                                
                                                await viewModel.deleteMovie(cartId: movie.cartId!, userName: "berke_demircan")
                                            }
                                            
                                        }label:{
                                            
                                            
                                            Image(systemName:"trash.fill")
                                                .foregroundColor(AppColors.gray)
                                        }
                                    }
                                    
                                    Text("Amount: \(movie.orderAmount!)")
                                        
                                        .foregroundColor(AppColors.white)
                                    
                                    Spacer()
                                    HStack{
                                        
                                        Spacer()
                                        Text("\(movie.price!) $")
                                            .foregroundColor(AppColors.white)
                                        
                                    }
                                    
                                    
                                }
                                
                                
                                
                                
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius:12)
                                    .fill(AppColors.appBackground)
                                    .shadow(radius:4)
                            )
                            .listRowBackground(Color.clear)
                            
                            
                            
                            
                            
                        }
                        .onDelete(perform: delete)
                        
                        
                    }.listStyle(.plain)
                     .scrollContentBackground(.hidden)
                    
                }
                
                if !viewModel.cartMovies.isEmpty{
                    
                    HStack{
                        
                        Text("Total Price :  \(viewModel.totalPrice) $")
                            .font(.system(size:32,weight:.heavy))
                        
                            .padding(.leading,10)
                            .padding(.bottom,30)
                            .foregroundColor(AppColors.white)
                            
                        
                        Spacer()
                        
                        
                        Button{
                            
                            
                        }label:{
                            
                            
                            Image(systemName:"arrow.right.circle.fill")
                                .font(.system(size:40,weight:.heavy))
                                .foregroundColor(AppColors.white)
                                .padding(.bottom,30)
                                .padding(.trailing,10)
                        }
                        
                    }.background(
                        RoundedRectangle(cornerRadius:12)
                            .fill(AppColors.gray)
                            .shadow(radius:4)
                            .frame(width:400,height:80)
                            .padding(.bottom,20)
                        
                    )
                    
                    
                    
                }
               
                
                
            }
            
            .onAppear{
                
                Task {
                    
                    await viewModel.loadCartMovies(userName: "berke_demircan")
                }
                
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColors.appBackground)
            
            
            
            
            
        
        
        
        
        
        
    }
    
    func delete(at offsets: IndexSet) {
        let cartMovie = viewModel.cartMovies[offsets.first!]
        Task{
            
            await viewModel.deleteMovie(cartId: cartMovie.cartId!, userName: cartMovie.userName!)
            
        }
    }
}

#Preview {
   
        CartScreen()
            
    
}
