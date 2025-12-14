//
//  FavoriteAPOD_Row_View.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 13/12/25.
//

import SwiftUI

struct FavoriteAPOD_Row_View: View {
    var apod: FavoriteAPOD
    var body: some View {
        HStack {
            if let uiImage =  apod.getImage() {
                Image(uiImage: uiImage)
                .resizable()
                .frame(width: 70,height: 70)
                .scaledToFit()
                .clipShape(Circle())
            }
            else {
                Image(systemName: "photo")
                    .resizable()
                    .frame(width: 70,height: 70)
                    .scaledToFit()
                    .clipShape(Circle())
            }
            Text(apod.title)
        }
    }
}

