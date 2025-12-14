//
//  SampleWebview.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 14/12/25.
//

import SwiftUI
import WebKit

struct SampleWebview: View {
    var body: some View {
        WebView(url: convertEmbedToWatchURL("https://www.youtube.com/embed/CC7OJ7gFLvE?rel=0"))
            .frame(width: .infinity, height: 300)
            .padding()
    }
    func convertEmbedToWatchURL(_ urlString: String) -> URL? {
        guard let url = URL(string: urlString) else { return nil }

        // Handle: https://www.youtube.com/embed/VIDEO_ID
        if url.path.contains("/embed/") {
            let videoID = url.path
                .replacingOccurrences(of: "/embed/", with: "")
                .components(separatedBy: "/")
                .first ?? ""

            return URL(string: "https://www.youtube.com/watch?v=\(videoID)")
        }

        // Return original URL if it's already valid and not an embed
        return url
    }
}

#Preview {
    SampleWebview()
}
