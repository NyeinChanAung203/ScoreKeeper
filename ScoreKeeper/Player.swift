//
//  Player.swift
//  ScoreKeeper
//
//  Created by Pit K Lim on 7/1/26.
//

import Foundation

struct Player : Identifiable{
    
    let id = UUID()
    
    var name: String
    var score: Int
    
}


extension Player: Equatable {
    static func == (lhs: Player, rhs: Player) -> Bool {
        lhs.name == rhs.name && lhs.score == rhs.score
    }
}
