//
//  APOD.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 12/12/25.
//

import Foundation



struct APOD: Codable {
    var title:String
    var date:String
    var copyright:String? = nil
    var explanation:String
    var hdurl:String? = nil
    var media_type:String? = nil
    var service_version:String? = nil
    var url:String
  
    
    
    
}
