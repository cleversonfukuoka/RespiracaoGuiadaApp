//
//  InfoView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 26/08/25.
//

import SwiftUI

struct InfoView: View {
    
    @ObservedObject var model: MenuData
    
    var body: some View {
        
        NavigationStack{
            
            ScrollView {
                
                VStack (spacing: 8.0) {
                    NavigationLink(model.timerStr,
                                   destination: InfoTimerSelectView(model: model)).buttonStyle(.glass)
                    
                    Text(model.description)
                    .padding(.bottom,22)
                    
                }.padding()
                    
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle(model.title)
        }
    }
}

#Preview {
    InfoView(model: MenuData(section: .spirit))
}
