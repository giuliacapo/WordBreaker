//
//  GameChooser.swift
//  CodeBreaker
//
//  Created by giulia on 22/11/2026.
//

import SwiftUI

struct GameChooser: View {
    //MARK: Data Owned By Me
    @State private var games: [CodeBreaker] = []
    
    var body: some View {
        NavigationStack{
            List($games, id: \.pegChoices, editActions: [.delete, .move]){ $game in
                NavigationLink{
                    CodeBreakerView(game: $game)
                }label:{
                    GameSummary(game: game)
                }
            }
            .listStyle(.plain)
            .toolbar{
                EditButton()
            }

        
        }
        .onAppear(){
            games.append(CodeBreaker(currentThemeName: "MasterMind", pegChoices: ["red", "blue", "green", "yellow"]))
            games.append(CodeBreaker(currentThemeName: "EarthTones",pegChoices: ["orange", "brown", "yellow", "green"]))
            games.append(CodeBreaker(currentThemeName: "UnderSee",pegChoices: ["blue", "indigo", "cyan"]))

        }
    }
}

#Preview {
    GameChooser()
}
