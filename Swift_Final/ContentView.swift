//
//  ContentView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/27/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            //setting the tabs for the tabview
            TabView{
                Tab("Browse", systemImage: "magnifyingglass.circle") {
                    BrowseView()
                }
                Tab("Developer", systemImage: "person.crop.circle.badge.questionmark.fill")
                {
                    DeveloperView()
                }
                Tab("Api Info", systemImage: "questionmark.circle") {
                    API_InfoView()
                }
            }
        }
        
        .padding()
    }
}

#Preview {
    ContentView()
}
