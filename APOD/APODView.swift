//
//  APODView.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 12/12/25.
//

import SwiftUI
import SwiftData
import UIKit
import WebKit


struct APODView: View {
    var APOD: APOD
    @State private var imageData: Data? = nil
    @State private var isSaving: Bool = false
    @State private var image = Image(systemName:"photo.fill")
    @Environment(\.modelContext) private var modelContext
  @Query private var favoriteAPODs: [FavoriteAPOD]
    private var isFavorite: Bool {
        withAnimation {
            favoriteAPODs.contains(where: {$0.title == APOD.title})
        }
    }
    

    var body: some View {
        
     
            ScrollView {
                VStack(spacing: 10) {
                    Text(APOD.title)
                        .font(.largeTitle.bold())
                    if APOD.media_type == "video" {
                        WebView(url: URL(string: convertEmbedToWatchURL(  APOD.url )  ))
                            .frame(maxWidth: .infinity)
                            .frame(height: 300)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    else {
                    
                    NavigationLink {
                        if let imageData = imageData, let uiImage = UIImage(data: imageData){
                            let image = Image(uiImage: uiImage)
                            ImageDeatilView(image: image)
                        }
                        else {
                            ImageDeatilView(image:   Image(systemName: "photo.fill"))}
                    }
                        label:{
                            if imageData != nil {
                                image
                                    .resizable()
                                    .frame(width: 350, height: 350)
                                    .aspectRatio(contentMode: .fit)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            }
                            else {
                                
                                AsyncImage(url: URL(string: APOD.hdurl!)) { image in
                                    image
                                        .resizable()
                                        .frame(width: 350, height: 350)
                                        .aspectRatio(contentMode: .fit)
                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                } placeholder: {
                                    ZStack {
                                        Image(systemName: "photo.fill")
                                            .resizable()
                                            .frame(width: 350, height: 350)
                                            .aspectRatio(contentMode: .fit)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))
                                        ProgressView()
                                    }
                                }
                            }
                        }
                    }
                    
                    if isFavorite {
                        
                        Button("Remove From Favorites") {
                            removeFromFavorites()
                        }
                        .buttonStyle(.glass)
                        
                    } else {
                        
                        Button("Add to Favorites") {
                            Task {
                                await   addToFavorites()
                            }
                        }
                        .buttonStyle(.glass)
                        
                    }
                    
                    Text(APOD.explanation)
                    
                    Text("Date: \(APOD.date)")
                        .font(.title2.bold())
                    
                    if let copyright = APOD.copyright {
                        Text("Copyright: \(copyright)")
                            .font(.title2.bold())
                    }
                }
                .padding()
                .padding(.top, 100)
                .overlay {
                    if isSaving {
                        ZStack {
                            Color.black.opacity(0.4)
                                .ignoresSafeArea()
                            
                            VStack(spacing: 12) {
                                ProgressView()
                                Text("Saving Data...")
                                    .font(.headline)
                            }
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(12)
                        }
                    }
                }
            }
            .task {
                if APOD.media_type == "image" {
                    imageData = await getImageData(urlString: APOD.hdurl!)
                    
                    if let imageData = imageData, let uiImage = UIImage(data: imageData) {
                        
                        
                        image = Image(uiImage: uiImage)
                    }
                    
                    
                }
            }
            
        
    }
 

    private func addToFavorites() async {
    
        isSaving = true
        if imageData == nil && APOD.media_type == "image" {
            imageData = await getImageData(urlString: APOD.hdurl!)
            if imageData == nil {
                imageData = await getImageData(urlString: APOD.url)
            }
        }
        isSaving = false
    
      let  favoriteAPOD = FavoriteAPOD(title: APOD.title, image: imageData, expainlation: APOD.explanation, date: APOD.date, copyright: APOD.copyright)
        
        
       
        
        if favoriteAPODs.contains(where: {$0.title == favoriteAPOD.title}) { return }
       
        do {
            modelContext.insert(favoriteAPOD)
            try modelContext.save()
            print("count: \(favoriteAPODs.count)")
        } catch {
            
            print("Failed to save favorite: \(error.localizedDescription)")
        }
    }

    private func removeFromFavorites() {
        let favoriteAPOD = favoriteAPODs.first(where: {$0.title == APOD.title})!
        
        do {
            modelContext.delete(favoriteAPOD)
            try modelContext.save()
            print("count: \(favoriteAPODs.count)")
            
        } catch {
            
            print("Failed to remove favorite: \(error.localizedDescription)")
        }
    }
    
    private func getImageData(urlString:String) async -> Data? {
        guard let url = URL(string: urlString) else {
            return nil as Data?
        }
        
    guard let imageData = try? await URLSession.shared.data(from: url).0 else {
            return nil as Data?
        }
        return imageData
    }


    func convertEmbedToWatchURL(_ urlString: String) -> String {
        guard let url = URL(string: urlString) else { return urlString }

        if url.path.contains("/embed/") {
            let videoID = url.path
                .replacingOccurrences(of: "/embed/", with: "")
                .components(separatedBy: "/")
                .first ?? ""

            return "https://www.youtube.com/watch?v=\(videoID)"
        }

        return urlString
    }
 

      
    
}

