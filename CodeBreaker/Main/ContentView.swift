//
//  ContentView.swift
//  CodeBreaker
//
//  Created by Justin Hold on 11/30/25.
//

import SwiftUI

struct ContentView: View {
    
    // MARK: - Properties
    @State private var buttonTapped: Bool = false
    
    
    // MARK: - View Body
    var body: some View {
        
        VStack {
            pegs(colors: [
                .red,
                .green,
                .blue,
                .yellow
            ])
            
            pegs(colors: [
                .red,
                .red,
                .green,
                .blue
            ])
            
            pegs(colors: [
                .yellow,
                .red,
                .green,
                .blue
            ])
        }
        .padding()
    }
    
    // MARK: - Logic
    /// Displays an array of colored pegs as rounded rectangles
    /// - Parameter colors: n array of `Color` values representing the colors of each peg
    ///   to be displayed in sequence from left to right.
    /// - Returns: A view containing a horizontal stack of colored rounded rectangles
    ///   (pegs) followed by a `MatchMarker` component showing match results.
    func pegs(colors: Array<Color>) -> some View {
        HStack {
            ForEach(colors.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(colors[index])
            }
            MatchMarker(matches: [.exact, .exact, .exact, .exact])
        }
    }
    
}





#Preview {
    ContentView()
}
