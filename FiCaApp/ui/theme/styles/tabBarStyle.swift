//
//  tabBarStyle.swift
//  FiCaApp
//
//  Created by Berke Demircan on 20.09.2025.
//

import Foundation
import SwiftUI

struct  TabBarStyle {
    
    static func setupTabBarStyle() {
        
        
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(AppColors.tabViewColor)
        
        
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor(AppColors.white)
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(AppColors.white)]
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor(AppColors.white)
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor(AppColors.white)]
        
        
        
        
        
        
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
    }
    
    
}
