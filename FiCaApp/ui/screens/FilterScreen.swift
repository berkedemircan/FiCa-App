//
//  FilterScreen.swift
//  FiCaApp
//
//  Created by Berke Demircan on 24.09.2025.
//

import SwiftUI

struct FilterScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State var isSelectedScifi = false
    @State var isSelectedAction = false
    @State var isSelectedDrama = false
    @State var isSelectedFantastic = false
    @State var minRating = 0.0
    @State var minPrice = ""
    @State var maxPrice = ""
    
    var onApply : (movieFilter) -> Void
    
    var body: some View {
        
       
            
            VStack {
                
                HStack{
                    
                    Button{
                        
                        dismiss()
                        
                        
                    }label:{
                        
                        Image(systemName:"arrow.backward")
                            .foregroundColor(AppColors.white)
                        
                        
                        
                    }
                    .padding(.leading,10)
                    
                    Spacer()
                    
                    
                    
                    Text("Filter Options")
                        .foregroundColor(AppColors.white)
                        .font(.headline)
                        .frame(alignment:.center)
                        .padding()
                    
                    Spacer()
                    
                }
                
                Text("Category")
                    .font(.headline)
                    .foregroundColor(AppColors.white)
                    .frame(maxWidth:.infinity,alignment:.topLeading)
                    .padding()
                
                
                ScrollView(.horizontal, showsIndicators: false) {
                    
                    HStack{
                        
                        
                        
                        Button{
                            
                            isSelectedScifi.toggle()
                            
                            
                        }label:{
                            
                            Text("Science Fiction")
                                .foregroundColor(AppColors.white)
                                .frame(alignment:.leading)
                                .padding()
                                .background(isSelectedScifi ? AppColors.black.opacity(0.6) : AppColors.appBackground)
                                .cornerRadius(12)
                                .shadow(radius: 8)
                                .padding()
                            
                            
                            
                            
                            
                        }
                        
                        Button{
                            
                            isSelectedAction.toggle()
                            
                            
                        }label:{
                            
                            Text("Action")
                                .foregroundColor(AppColors.white)
                                .frame(alignment:.leading)
                                .padding()
                                .background(isSelectedAction ? AppColors.black.opacity(0.6) : AppColors.appBackground)
                                .cornerRadius(12)
                                .shadow(radius: 8)
                                .padding()
                            
                            
                            
                            
                            
                        }
                        
                        Button{
                            
                            isSelectedDrama.toggle()
                            
                            
                        }label:{
                            
                            Text("Drama")
                                .foregroundColor(AppColors.white)
                                .frame(alignment:.leading)
                                .padding()
                                .background(isSelectedDrama ? AppColors.black.opacity(0.6) : AppColors.appBackground)
                                .cornerRadius(12)
                                .shadow(radius: 8)
                                .padding()
                            
                            
                            
                            
                        }
                        
                        Button{
                            
                            isSelectedFantastic.toggle()
                            
                            
                        }label:{
                            
                            Text("Fantastic")
                                .foregroundColor(AppColors.white)
                                .frame(alignment:.leading)
                                .padding()
                                .background(isSelectedFantastic ? AppColors.black.opacity(0.6) : AppColors.appBackground)
                                .cornerRadius(12)
                                .shadow(radius: 8)
                                .padding()
                            
                            
                            
                            
                            
                        }
                        
                        
                    }
                }
                
                
                Text("Min Rating")
                    .font(.headline)
                    .foregroundColor(AppColors.white)
                    .frame(maxWidth:.infinity,alignment:.topLeading)
                    .padding()
                
                
                Slider(value: $minRating, in: 0...10,step:0.1)
                    .padding()
                    .tint(AppColors.white)
                
                HStack{
                    
                    Text("\(minRating, specifier: "%.1f")")
                        .foregroundColor(AppColors.white)
                        .font(.subheadline)
                    
                    
                    Image(systemName:"star.fill")
                        .foregroundColor(AppColors.starYellow)
                    
                }
                
                
                Text("Price")
                    .font(.headline)
                    .foregroundColor(AppColors.white)
                    .frame(maxWidth:.infinity,alignment:.topLeading)
                    .padding()
                
                HStack{
                    
                    TextField("Min Price",text:$minPrice)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.decimalPad)
                        .padding()
                        .frame(width:125)
                    
                    
                    Text("-")
                        .foregroundColor(AppColors.white)
                        .font(.system(size:32,weight:.bold))
                    
                    TextField("Max Price",text:$maxPrice)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.decimalPad)
                        .padding()
                        .frame(width:125)
                    
                    Spacer()
                    
                }
                
                
                
                
                Button{
                    
                    var selectedCategories : [String] = []
                    
                    if isSelectedScifi { selectedCategories.append("Science Fiction") }
                    if isSelectedAction { selectedCategories.append("Action") }
                    if isSelectedDrama { selectedCategories.append("Drama") }
                    if isSelectedFantastic { selectedCategories.append("Fantastic") }
                    
                    let filter = movieFilter(
                        categories: selectedCategories,
                        minRating: minRating,
                        minPrice: Int(minPrice),
                        maxPrice: Int(maxPrice)
                                    )
                    
                    onApply(filter)
                    
                    
                    dismiss()
                    
                    
                    
                }label : {
                    
                    Text("Apply")
                        .foregroundColor(AppColors.white)
                        .font(.system(size:32,weight:.bold))
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(.blue)
                                .frame(width:180,height:60)
                        )
                    
                        .padding(.top,100)
                    
                    
                    
                }
                
                
                
                
                
                
                
                
                
                
                
                Spacer()
                
                
                
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(AppColors.appBackground)
                
            
        
    }
}

#Preview {
    FilterScreen(onApply: { _ in })
}
