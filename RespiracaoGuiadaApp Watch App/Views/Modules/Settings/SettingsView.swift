//
//  SettingsView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 13/08/25.
//

import SwiftUI

struct SettingsView: View {
    
    var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    var body: some View {

        VStack (alignment: .center) {
            
            Text("Feito por")
            Text("Cleverson Fukuoka")
                .font(.footnote)
            
            Text("Versão - \(version)")
                .font(.footnote)
                .padding(.top, 16)
            
        }
        
        
    }
}

#Preview {
    SettingsView()
}
