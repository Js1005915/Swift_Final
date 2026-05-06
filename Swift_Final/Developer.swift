//
//  Developer.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/27/26.
//

import Foundation
import SwiftUI

enum Developer: String, CaseIterable, Identifiable{
    var id: Developer {self} //id is made so it can do .allcases
    
    //the ol cases
    case name = "Joshua Schumann"
    case coding = "IOS Developer"
    case passion = "I love coding in Godot!"
    
    
    //im the computed property!!!!!
    var image: String {
        switch self{
        case .passion:
            return "gdlogo" //name of the gdlogo image in my assets
            
        default :
            return "i broke" //just an error
        }
            
        
        
        
        
    }
}
