//
//  BrowseView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/27/26.
//

import SwiftUI


struct BrowseView: View {
    @StateObject private var viewModel = PlayerModelView()
    // this is a list of names, that I have hard coded to autofill the list
    @State private var names: [String] = ["Tey3", "VIktaVon", "Derpy_PuppyXD", "ZooWeeMamaXD", "meow"]
    @State var selectedPlayer: Player? = nil
    @State var userInput : String = ""
    
    var body: some View {
        NavigationStack{
            ScrollView {
                Text("Minecraft Users")
                    .font(.title.bold())
                VStack {
                    
                    LazyVGrid(columns: Array(repeating: GridItem(), count: 1)) {
                        //this goes through the list of strings called name
                        ForEach(names, id: \.self) { name in
                            //this is beautifully ugly, it creates a navlink to detailedview, it requires a player so we are passing all of its information, when there is an error, or isnt loading fast enough, it will pass this player I have premade that is all placeholder information
                            NavigationLink(destination: DetailedView(player: viewModel.players[name] ?? Player(id: "null", username: "Unknown User!", avatar: "https://crafthead.net/avatar/8667ba71b85a4004af54457a9734eed7", skin_texture: "https://textures.minecraft.net/texture/60a5bd016b3c9a1b9272e4929e30827a67be4ebb219017adbbc4a4d22ebd5b1"))) {
                                    VStack {
                                        //this creates a vstack that has the players avatar and name
                                        
                                        // loading the avatar, while it is loading, it will set it to the default skin avatar
                                        //has [name] because it can be nil, and it will throw an error if we dont have a catch for that
                                        if let url = URL(string: viewModel.players[name]?.avatar ?? "https://crafthead.net/avatar/8667ba71b85a4004af54457a9734eed7") {
                                            AsyncImage(url: url)
                                                .frame(width: 93, height: 93)
                                                .padding(45)
                                                .border(Color.black, width: 2)
                                        }
                                        //players username, puts loading when its not loaded in yet
                                        Text(viewModel.players[name]?.username ?? "Loading...")
                                            .font(.title2.bold())
                                            .padding(5)
                                            .frame(width: 200, height: 40)
                                            .background(.purple)
                                            .foregroundColor(.white)
                                            .border(Color.black, width: 2)
                                                
                                            
                                    }
                                }
                            //the ol great onappear that makes everything reload and work when it finally does load
                                .onAppear {
                                    viewModel.fetchPlayerData(name: name)
                                }
                            }
                        }
                        
                        Spacer()
                        
                        TextField("Enter Username Here", text: $userInput)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)
                        
                        Button("Search & Add Player") {
                            names.append(userInput)
                            userInput = ""
                        }
                    }
                }
            }
            
        }
        }



#Preview {
    BrowseView()
}
