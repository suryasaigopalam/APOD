//
//  ContentView.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 12/12/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    let api = API()
   @State var APOD:APOD? = nil
 
    var body: some View {
        NavigationStack {
            TabView {
                Tab("Home",systemImage: "house") {
                    
                    ZStack {
                        Color("ContentView")
                        Group {
                            if let APOD = APOD {
                                APODView(APOD: APOD)
                                    
                                
                            }
                            else {
                                VStack {
                                    Text("Unable to load the infromation")
                                    Button("Try Again") {
                                        Task {
                                            await fetchAPOD()
                                        }
                                    }
                                    .buttonStyle(.glass)
                                }
                            }
                            
                        }
                      
                        
                        
                        
                    }
                    .ignoresSafeArea()
                    .navigationTitle("Home")
                    .task {
                        
                        await fetchAPOD()
                        
                    }
                
                }
                
                
                Tab("Selection",systemImage: "magnifyingglass.circle.fill") {
                    APODSelection()
                }
                Tab("Favorites",systemImage: "star.circle.fill") {
                    FavoriteAPODView()
                }
                
                
            }
        }
    }
        
        
        
        func fetchAPOD() async  {
            
            
            
            APOD = await api.fetchData()
            
            
        }
        
        
        
      
        
    
}

#Preview {
    do {
        let schema = Schema([FavoriteAPOD.self])
        let modelConfiguration = ModelConfiguration(
            isStoredInMemoryOnly: true
        )
        let modelCotainer = try ModelContainer(
            for: schema,
            configurations: [modelConfiguration]
        )
       return ContentView()
            .modelContainer(modelCotainer)
    } catch {
        return ContentView()

    }
}
