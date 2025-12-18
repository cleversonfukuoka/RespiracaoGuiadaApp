//
//  MindStart.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 13/08/25.
//

import SwiftUI
import WatchKit

struct MindStartView: View {
    
    @Environment(\.dismiss) var dismiss
    @State var selection: Int = 1
    @ObservedObject var model: MenuData
    
    var body: some View {
                       
        ZStack {
            
            bg
            
            TabView(selection: $selection)  {
                
                buttonEnd
                
                animations
                    .tag(1)
                
                MindTimerView(minutos: model.timerInt, onComplete: {
                    dismiss()
                })
                    .tag(2)
                
                NowPlayingView()
                    .tag(3)
                
                               
            }
            .tabViewStyle(.verticalPage)
            .navigationBarBackButtonHidden()
            
        }
        
        
    }
}


// MARK: - Viewbuilders
extension MindStartView {
    
    @ViewBuilder
    var buttonEnd: some View {
       
        Button("Finalizar") {
            dismiss()
        }
        .glassEffect(.regular.tint(.red).interactive())
        .padding()
        .tag(0)
        
    }
    
    @ViewBuilder
    var animations: some View {
        
        switch model.section {
        case .spirit:
            SpiritAnimationView()
        case .breath:
            BreathAnimationView()
        case .reflect:
            ReflectAnimationView()
        }
    }
    
    @ViewBuilder
    var bg: some View {
        
        LinearGradient(gradient: Gradient(colors: [Color.black,
                                                   Color.black,
                                                   Color.black,
                                                   Color.gray
                                        .opacity(0.2)]),
                       startPoint: .top,
                       endPoint: .bottom)
        .ignoresSafeArea()
        
    }
    
}

#Preview {
    MindStartView(model: MenuData(section: .spirit))
}
