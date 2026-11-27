//
//  SwiftUIView.swift
//  CodeBreaker
//
//  Created by giulia on 24/11/2026.
//

import SwiftUI

struct GameSummary: View {
    let game: CodeBreaker
    
    var body: some View {
        VStack(alignment: .leading){
            Text(game.currentThemeName).font(.title)
            PegChooser(choises: game.pegChoices)
                .frame(maxHeight: 50)
            Text("^[\(game.attempts.count) attempt](inflect: true)")
        }

    }
}

#Preview {
    List{
        GameSummary(game: CodeBreaker(currentThemeName: "Preview", pegChoices: ["red", "cyan", "yellow"]))
    }
    List{
        GameSummary(game: CodeBreaker(currentThemeName: "Preview", pegChoices: ["red", "cyan", "yellow"]))
    }
    .listStyle(.plain)
}
