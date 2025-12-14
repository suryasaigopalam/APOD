//
//  FavoriteAPODView.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 13/12/25.
//

import SwiftUI
import SwiftData

struct FavoriteAPODView: View {
    @Query var favoriteAPODs:[FavoriteAPOD]
    var body: some View {
        NavigationStack {
            Group {
                if favoriteAPODs.isEmpty {
                    Text("No Favorite APODs")
                        .foregroundStyle(.secondary)
                } else {
                    List(favoriteAPODs, id: \.title) { favoriteAPOD in
                        NavigationLink {
                            FavoriteAPOD_Detail_View(favoriteAPOD: favoriteAPOD)
                        }
                        label: {
                            FavoriteAPOD_Row_View(apod: favoriteAPOD)}
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoriteAPODView()
}
