//
//  PlayerModelView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/29/26.
//

import SwiftUI
internal import Combine

class PlayerModelView: ObservableObject {
    @Published var success: Bool = false
    
    //This is a list of players, which does String: Player. This is key value pairs, so everytime you search a name, it can add it and give a corresponding name to the player
    @Published var players: [String: Player] = [:]
    
    
    
    func fetchPlayerData(name: String){
        guard let url = URL(string: "https://playerdb.co/api/player/minecraft/\(name)") else { return }
        
        
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print("The Error: \(error)")
                return
            }
            
            guard let data = data else { return }
            
            do {
                
                //the decoding of the JSON get, using the PlayerModel, which also call all of its children, so calls data and player as well
                let PlayerModel = try JSONDecoder().decode(PlayerModel.self, from: data)
                
            
                DispatchQueue.main.async {
                    //adds the player to the list of players, with its corresponding name, so if you look up john, it does "john" : johnplayer
                    self.players[name] = PlayerModel.data.player
                    self.success = PlayerModel.success
                    
                    
                    
                }
            }
            catch {
                print("Decoding failed blud: \(error)")
            }
            
            
            
            
        }.resume()
    }
}
