//
//  MatchMarker.swift
//  CodeBreaker
//
//  Created by Justin Hold on 12/4/25.
//

import SwiftUI

enum Match {
    case noMatch, exact, inexact
}

struct MatchMarker: View {
    
    // MARK: - Properties
    var matches: [Match]
    
    
    // MARK: - View Body
    var body: some View {
        HStack {
            VStack {
                Circle()
                Circle()
                    .strokeBorder(
                        Color.primary,
                        lineWidth: 3
                    )
                    .aspectRatio(1, contentMode: .fit)
            }
            VStack {
                Circle()
                Circle()
                    .opacity(0.1)
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        
        let exactCount = matches.count { $0 == .exact }
        
        let foundCount = matches.count { $0 != .noMatch }
        
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(
                foundCount > peg ? Color.primary : Color.clear,
                lineWidth: 2
            )
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarker(matches: [.noMatch, .exact, .inexact])
}
