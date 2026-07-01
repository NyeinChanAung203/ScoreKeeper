//
//  SettingView.swift
//  ScoreKeeper
//
//  Created by Pit K Lim on 7/1/26.
//

import SwiftUI

struct SettingView: View {
    @Binding var startingPoints: Int
    @Binding var doesHighestScoreWin: Bool
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Game Rules")
                .font(.headline)
            Divider()
            Picker("Win condition", selection: $doesHighestScoreWin) {
                Text("Highest score wins")
                    .tag(true)
                Text("Lowest score win")
                    .tag(false)
            }
            Picker("Staring points", selection: $startingPoints){
                Text("0 starting points")
                    .tag(0)
                Text("10 starting points")
                    .tag(10)
                Text("20 starting points")
                    .tag(20)
            }
        }
        .padding()
        .background(.thinMaterial, in: .rect(cornerRadius: 10.0))
    }
}

#Preview {
    @Previewable @State var doesHighScoreWin = true
    @Previewable @State var startingPoints = 10
    SettingView(startingPoints: $startingPoints, doesHighestScoreWin: $doesHighScoreWin)
}
