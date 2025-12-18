//
//  MindTimerView.swift
//  RespiracaoGuiadaApp
//
//  Created by Cleverson Fukuoka on 16/12/25.
//

import SwiftUI

struct MindTimerView: View {
    
    @StateObject private var timeManager:TimeManager

    init(minutos: Int,
         onComplete: @escaping () -> Void ){
        _timeManager = StateObject(wrappedValue: TimeManager(minutos: minutos,
                                                             onComplete: onComplete))
    }
    
    var body: some View {
        
        VStack(spacing:22){
            CircleView
            buttonPlay
        }
    }
    
}

// MARK: Components

extension MindTimerView {
    @ViewBuilder
    var buttonPlay: some View {
        
        Button(action: didTapStart){
            Image(systemName: timeManager.isRunning ? "play.fill" : "pause.fill")
                .frame(width:33, height:33)
                .glassEffect()
        }
        .buttonStyle(.plain)
    }
    
    @ViewBuilder
    var CircleView: some View {
        ZStack {
            
            Circle()
                .stroke(lineWidth: 10)
                .opacity(0.2)
            
            Circle()
                .trim(from: 0, to: timeManager.progress)
                .stroke(style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .foregroundStyle(.green)
                .rotationEffect(.degrees(-90))
                .animation(.linear,value: timeManager.progress)
            
            Text(timeManager.timer)
                .font(.title3)
                .bold()
                .frame(width:100)
        }
    }
}

// MARK: Actions
extension MindTimerView {
    private func didTapStart(){
        self.timeManager.isRunning.toggle()
    }
}

#Preview {
    MindTimerView(minutos: 1, onComplete: {})
}
