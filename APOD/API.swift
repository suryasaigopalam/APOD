//
//  API.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 12/12/25.
//

import Foundation

struct API {
    
    
    
    
    
    
    func fetchData() async -> APOD? {
        return await fetchData(date: "")
    }
    
 func fetchData(date: String) async -> APOD? {
        let baseURL = "https://api.nasa.gov/planetary/apod?api_key=BTRc0jiwPBEbvaQAd7CjffQiNZkqf2jOrlaFFYdk&date="
     
     do {
         let url = URL(string: baseURL+date)
         
         let data =  try await URLSession.shared.data(from: url!).0
         
         let APOD = try JSONDecoder().decode(APOD.self, from: data)
         return  APOD
     } catch {
         
         return nil
     }
        
    
        
    }
    
}
