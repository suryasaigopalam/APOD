//
//  APODApp.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 12/12/25.
//

import SwiftUI
import SwiftData

@main
struct APODApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
               
                
        }
        .modelContainer(for:FavoriteAPOD.self)
        
    }
}
