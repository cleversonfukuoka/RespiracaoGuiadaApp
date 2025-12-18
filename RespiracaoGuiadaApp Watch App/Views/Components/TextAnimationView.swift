//
//  TextAnimationView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 23/09/25.
//

import SwiftUI

struct TextAnimationView: View {
    
    @Binding var isAnimation: Bool    //Alteração do State
    
    var body: some View {
        Text(isAnimation ? "Inspire" : "Expire")
            .font(.footnote)
    }
}

#Preview {
    TextAnimationView(isAnimation: .constant(true))
}
