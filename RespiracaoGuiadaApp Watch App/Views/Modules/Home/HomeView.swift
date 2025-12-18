//
//  HomeView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 13/08/25.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var breath = MenuData(section: .breath)
    @StateObject var spirit = MenuData(section: .spirit)
    @StateObject var reflect = MenuData(section: .reflect)
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                LinearGradient(gradient: Gradient(colors:
                            [Color.black, Color.black,
                             Color.teal.opacity(0.3)]),
                               startPoint: .topLeading,
                               endPoint: .bottom)
                .ignoresSafeArea()
                
                TabView {
                    MenuItemView(model: self.spirit)
                    MenuItemView(model: self.breath)
                    MenuItemView(model: self.reflect)
                    
                    VStack (spacing: 8.0 ){
                        NavigationLink("Configurações",
                            destination: SettingsView())
                        .buttonStyle(.glass)
                        NavigationLink("Sobre",
                            destination: AboutView())
                        .buttonStyle(.glass)
                    }
                    .padding()
                }
                .tabViewStyle(.verticalPage)
            }
        }
    }
}

#Preview {
    HomeView()
}
