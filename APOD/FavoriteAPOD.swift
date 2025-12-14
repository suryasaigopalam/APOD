//
//  FavoriteAPOD.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 13/12/25.
//

import Foundation
import SwiftData
import UIKit
import SwiftUI

@Model
class FavoriteAPOD {
    var title:String
    var image:Data?
    var expainlation:String
    var date:String
    var copyright:String?
    
    init(title: String, image: Data? = nil, expainlation: String, date: String, copyright: String? = nil) {
        self.title = title
        self.image = image
        self.expainlation = expainlation
        self.date = date
        self.copyright = copyright
    }
    
    func getImage() -> UIImage? {
        
        image.flatMap { UIImage(data: $0) }
    }
}
