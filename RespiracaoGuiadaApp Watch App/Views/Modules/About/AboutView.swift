//
//  AboutView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 13/08/25.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        
        ScrollView {
            
            VStack(alignment: .leading, spacing: 8.0) {
                
                Text("Title")
                    .font(.headline)
                    .bold()
                
                Text("Este app foi criado para ajudar você a encontrar equilibrio e paz...")
                    .padding(.bottom,22)
                
            }
            .padding()
        }
    }
}

#Preview {
    AboutView()
}
