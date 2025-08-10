//
//  ANZCodingTaskApp.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import SwiftUI

@main
struct ANZCodingTaskApp: App {
    
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            
            RootView()
                .environmentObject(coordinator)
        }
    }
}
