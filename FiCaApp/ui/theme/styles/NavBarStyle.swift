//
//  NavBarStyle.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import Foundation
import SwiftUI


struct NavBarStyle {
    
    static  func setupNavigationBarStyle() {
        
        let appearance = UINavigationBarAppearance()
        
        appearance.backgroundColor = UIColor(AppColors.midnightBlue)
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(AppColors.white),
            .font: UIFont(name: "BackInBlackDemo", size: 22)!
        ]
        
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor(AppColors.white),
            .font: UIFont(name: "BackInBlackDemo", size: 44)!
        ]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        
        
        
    }
    
    
    
    
}
