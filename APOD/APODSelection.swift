//
//  APODSelection.swift
//  APOD
//
//  Created by Surya Sai Gopalam on 13/12/25.
//

import SwiftUI

struct APODSelection: View {
    let api = API()
    
    @State private var date: Date = .now
    
    @State private var minDate: Date = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "America/New_York") ?? .current
        var comps = DateComponents()
        comps.year = 1995
        comps.month = 6
        comps.day = 16
        return calendar.date(from: comps) ?? Date(timeIntervalSince1970: 803923200)
    }()
    
    @State private var maxDate:Date = {
        let now = Date()
        let eastern = TimeZone(identifier: "America/New_York") ?? .current
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = eastern
        let comps = calendar.dateComponents([.year, .month, .day], from: now)
        return calendar.date(from: comps) ?? now
    }()

    @State var  APOD: APOD? = nil
    @State private var isLoading = false
    
    var body: some View {
        ZStack {
            Color("SelectionView")
            
            Group {
                if APOD != nil {
                    VStack(spacing:3) {
                        DatePicker("Select Date ", selection: $date, in: minDate...maxDate, displayedComponents: .date)
                            .padding(.top,50)
                            .padding()
                          
                        
                        
                        
                        if isLoading {
                            ProgressView()
                        } else if let APOD = APOD {
                            APODView(APOD: APOD)
                              
                        }
                        
                        
                    }
                    

                }
                
                else {
                    VStack {
                        Text("Unable to load the infromation")
                        Button("Try Again") {
                            Task {
                                 fetch()
                            }
                        }
                        .buttonStyle(.glass)
                    }
                }
            }
        }
        .task {
            isLoading = true
            APOD = await api.fetchData()
            isLoading = false
        }
        .onChange(of: date) {
            fetch()
        }
        .ignoresSafeArea()
    }
    
    func fetch() {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let formattedDate = formatter.string(from: self.date)
        APOD = nil
        isLoading = true
        Task {
            APOD = await api.fetchData(date: formattedDate)
            isLoading = false
        }
    }
    
   
}

#Preview {
    APODSelection()
}
