//
//  ContentView.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import SwiftUI

struct MainScreen: View {
    
    init() {
        
        NavBarStyle.setupNavigationBarStyle()
        TabBarStyle.setupTabBarStyle()
        
     }
    
    @ObservedObject var viewModel = MainViewModel()
    @ObservedObject var favViewModel = FavViewModel()
    @State var isFilterSheet = false
    @State private var activeFilter: movieFilter? = nil
    
    var filteredMovies: [Movie] {
        var movies = viewModel.moviesList
        
        if let filter = activeFilter {
            if !filter.categories.isEmpty {
                movies = movies.filter { movie in
                    filter.categories.contains(movie.category ?? "")
                }
            }
            
            movies = movies.filter { movie in
                (movie.rating!) >= filter.minRating
            }
            
            if let min = filter.minPrice {
                movies = movies.filter { movie in
                    (movie.price ?? 0) >= min
                }
            }

            if let max = filter.maxPrice {
                movies = movies.filter { movie in
                    (movie.price ?? 0) <= max
                }
            }
        }
        
        return movies
    }

    
    
    
    
    var body: some View {
        
        TabView{
            
            
            NavigationStack {
                Group {
                    if filteredMovies.isEmpty {
                        VStack {
                            Spacer()
                            Text("No movies")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(AppColors.white)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(AppColors.appBackground)
                    } else {
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(filteredMovies) { movie in
                                    NavigationLink(destination: DetailScreen(movie: movie)) {
                                        MovieItem(movie: movie , favViewModel: favViewModel)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                .background(AppColors.appBackground)
                .navigationTitle("FiCa")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            isFilterSheet = true
                        } label: {
                            Image(systemName:"slider.horizontal.3")
                                .foregroundColor(AppColors.white)
                        }
                    }
                }
                .sheet(isPresented:$isFilterSheet) {
                    FilterScreen { filter in
                        activeFilter = filter
                    }
                    .presentationDetents([.large])
                }
                .onAppear {
                    Task {
                        await viewModel.getMovies()
                    }
                }
            }

            
            .tabItem{
                Label("Ana Sayfa",systemImage:"house")
            }
        
           
                
                
            NavigationStack{
                
                FavScreen(favViewModel: favViewModel)
                
                    .background(AppColors.appBackground)
                    .navigationTitle("Favourites")
                    .navigationBarTitleDisplayMode(.inline)
                
                
                    
                   
                    
                    
                    
                 
                
                
            }
            .tabItem{
                        
                        Label("Favourites",systemImage:"heart")
                    }
                
                
            NavigationStack{
                
            
                    
                    CartScreen()
                        .background(AppColors.appBackground)
                        .navigationTitle("Cart")
                        .navigationBarTitleDisplayMode(.inline)
                    
                    
                    
                
                
                
                
                
            }
                    .tabItem{
                        
                        Label("Cart",systemImage:"bag")
                    }
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
            
            
            
            
            
            
        }
        
        
    }
    
    
    
}

#Preview {
    MainScreen()
}
