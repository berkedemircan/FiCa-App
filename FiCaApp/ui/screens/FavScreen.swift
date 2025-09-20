//
//  FavScreen.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import SwiftUI





struct FavScreen: View {
    @ObservedObject var favViewModel: FavViewModel

    var body: some View {
        
        
        
        
        
        
        VStack {
            if favViewModel.favorites.isEmpty {
                
                VStack {
                    Spacer()
                    Text("No favorites yet")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(AppColors.white)
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(favViewModel.favorites) { movie in
                            NavigationLink(destination: DetailScreen(movie: movie)) {
                                MovieItem(movie: movie, favViewModel: favViewModel)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 12) 
                }
                .onAppear {
                    favViewModel.loadFavorites()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.appBackground.ignoresSafeArea())
    }
         
         
}
         
 

#Preview {
    
        FavScreen(favViewModel: FavViewModel())
    
}
         

