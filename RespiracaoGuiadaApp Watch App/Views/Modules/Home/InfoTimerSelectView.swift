//
//  InfoTimerSelectView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 26/08/25.
//

import SwiftUI

struct InfoTimerSelectView: View {
    
    @Environment(\.dismiss) var dismiss
    
    let timers = [1,2,3,4,5,6,7,8,9,10]
    
    @ObservedObject var model: MenuData
    
    var body: some View {
        
        ScrollView {
            
            LazyVStack {
                
                ForEach(timers, id: \.self) { timer in
                                                    
                    let plural = timer == 1 ? "": "s"
                    
                    Button("\(timer) Minuto\(plural)") {
                        
                        model.setTimer(timer: timer)
                        model.timerInt = timer
                        dismiss()
                
                    }.buttonStyle(.glass)
                    
                }
                
            }
            .navigationTitle(model.title)
            .navigationBarTitleDisplayMode(.inline)
            .padding()
        }

    }
}

#Preview {
    InfoTimerSelectView(model: MenuData(section: .spirit))
}
