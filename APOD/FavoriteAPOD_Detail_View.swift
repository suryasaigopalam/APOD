//
//  FavoriteAPOD_Detail_View.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 14/12/25.
//

import SwiftUI
import SwiftData

struct FavoriteAPOD_Detail_View: View {
    let favoriteAPOD:FavoriteAPOD
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @Query var favoriteAPODs:[FavoriteAPOD]
    var body: some View {
        
            VStack(spacing: 10) {
                Text(favoriteAPOD.title)
                    .font(.largeTitle.bold())
                
                
                Group {
                    if let uiImage = favoriteAPOD.getImage() {
                        NavigationLink{
                            ImageDeatilView(image: Image(uiImage: uiImage))
                        } label:{
                            Image(uiImage: uiImage)
                                .resizable()
                                .frame(width: 350, height: 400)
                                .aspectRatio(contentMode: .fit)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                    } else {
                        Image(systemName: "photo.fill")
                            .resizable()
                            .frame(width: 350, height: 400)
                            .aspectRatio(contentMode: .fit)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    
                }
                
                Button("Remove From Favorites") {
                    removeFromFavorites()
                }
                .buttonStyle(.glass)
                
                
                Text(favoriteAPOD.expainlation)
                
                Text("Date: \(favoriteAPOD.date)")
                    .font(.title2.bold())
                
                
                Text("Copyright: \(favoriteAPOD.copyright ?? "N/A")")
                    .font(.title2.bold())
                
            
        }
        }
private func removeFromFavorites() {
    let favoriteAPODToDelete = favoriteAPODs.first(where: {$0.title == favoriteAPOD.title})!
    
    do {
        modelContext.delete(favoriteAPODToDelete)
        try modelContext.save()
        print("count: \(favoriteAPODs.count)")
        dismiss()
        
    } catch {
        
        print("Failed to remove favorite: \(error.localizedDescription)")
    }
}
    }

