//
//  PlayerModel.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/29/26.
//

import Foundation

//top layer, only wanted its data and if it succeeded
struct PlayerModel: Decodable {
    let data : PData
    let success : Bool
}

//data layer contains player, which we then reference player
struct PData : Decodable {
    let player : Player
}

//the player struct, it hold all the info from the JSON that I want
struct Player: Decodable, Identifiable{
    let id : String
    let username : String
    let avatar : String
    let skin_texture : String
}
