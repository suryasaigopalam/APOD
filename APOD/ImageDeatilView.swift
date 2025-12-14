//
//  ImageDeatilView.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 14/12/25.
//

import SwiftUI

struct ImageDeatilView: View {
    let image:Image
    @State private var scale: CGFloat = 1.0
      @State private var lastScale: CGFloat = 1.0
    var body: some View {
        image
            .resizable()
                        .scaledToFit()
                        .scaleEffect(scale)
                        .gesture(
                            MagnificationGesture()
                                .onChanged { value in
                                    scale = lastScale * value
                                }
                                .onEnded { _ in
                                    
                                    scale = min(max(scale, 1), 5)
                                    lastScale = scale
                                }
                        )
                        .animation(.easeOut, value: scale)
    }
}

#Preview {
    ImageDeatilView(image: Image(systemName: "house"))
}
