//
//  DeveloperView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/27/26.
//

import SwiftUI

struct DeveloperView: View {
    
    
    var body: some View {
        ForEach(Developer.allCases) {
            dev in
            
            //checks if the dev case is the passion one, cuz it uses the dev.image to import the gdlogo
            if dev.rawValue == "I love coding in Godot!" {
                Text(dev.rawValue)
                    .font(.subheadline)
                    
                Image(dev.image)
                    .padding()
            }
            else {
                Text(dev.rawValue)
                    .font(.title)
                    .padding()
            }
        }
       
    }
}

#Preview {
    DeveloperView()
}
