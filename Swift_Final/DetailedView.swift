//
//  DetailedView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 5/1/26.
//

import SwiftUI

struct DetailedView: View {
    //dismiss is a kinda built in function for navigation links, so you can go back
    @Environment(\.dismiss) var dismiss
    let player: Player
    var body: some View {
        VStack {
            Text(player.username)
                .font(.largeTitle)
                .padding()
            
            Text("Id: \(player.id)")
            
            Spacer()
            
            
            if let url = URL(string: player.avatar){
                //the url is the player avatar, asyncs cuz it has to pull
                AsyncImage(url: url)
                    .scaledToFit()
                    .frame(width: 10, height: 10)
                    .padding(45)
                    
                    
            }
            
            Spacer()
            
            
            Text("Skin Texture")
                .font(.title)
            
            if let url2 = URL(string: player.skin_texture){
                //same thing but with skin texture image
                AsyncImage(url: url2)
                    .scaledToFit()
                    .frame(width: 10, height: 10)
                    .padding(45)
                    
                    
            }
            
            Button("Close") {
                dismiss()
            }
        }
    }
}


//this is a fake character in the preview so i could see what was happening
#Preview {
    DetailedView(player: Player(id: "0", username: "Test", avatar: "https://crafthead.net/avatar/b9eb12672b48452a97955510c9d2bf69", skin_texture: "https://textures.minecraft.net/texture/587a2245b2e662c218b4c28222af8fe1fbf5ad35641cce4f428bd33400faf362"))
}
