//
//  MenuItemView.swift
//  RespiracaoGuiadaApp
//
//  Created by Cleverson Fukuoka on 24/08/25.
//

import SwiftUI

struct MenuItemView: View {
    
    @ObservedObject var model: MenuData
    @State var isInfo: Bool = false
    
    var body: some View {
        
        HStack {
        
            leftView
            
            Spacer()
            
            rightView
                        
        }
        .padding()
        .fullScreenCover(isPresented: $isInfo,
                         content: {
            InfoView(model: model)
        } )
    }
}

// MARK: - Actions

extension MenuItemView {
    private func tapMoreButton() {
        self.isInfo = true
        print("Levar para navegação da tela de informação")
    }
}

//MARK: - Views

extension MenuItemView {
    
    @ViewBuilder
    var leftView: some View {
        
        NavigationLink(destination: MindStartView(model: model)) {
            
            VStack (alignment: .leading, spacing: 8.0){
                Image(systemName: model.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 56, height: 56)
                    .foregroundColor(Color.teal.opacity(0.5))
                    .accessibilityLabel("Icone \(model.title)")
                
                Text(model.title)
                    .bold()
                    .accessibilityLabel("Titulo \(model.title)")
                
                Text(model.timerStr)
                    .font(.footnote)
            }
        }
        .buttonStyle(.plain)
        .padding()
    }
    
    @ViewBuilder
    var rightView: some View {
        Button(action: tapMoreButton) {
            VStack {
                Image(systemName: "ellipsis.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundColor(Color.teal.opacity(0.5))
                    
                Spacer()
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    MenuItemView(model: MenuData(section: .spirit))
}
