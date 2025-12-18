//
//  SpiritAnimationView.swift
//  RespiracaoGuiadaApp
//
//  Created by Cleverson Fukuoka on 21/09/25.
//

import SwiftUI

struct SpiritAnimationView: View {
    
    @State var isAnimation: Bool = false
    
    private var counts: Int = 20
    private var width: CGFloat = 120
    private var height: CGFloat = 120
    
    var body: some View {
     
        ZStack {
            
            ForEach(0..<self.counts, id: \.self){ index in
                
                let angle = Double(index) * (360.0 / Double(self.counts))
            
                AnimationItemView
                    .offset(y:isAnimation ? -100 : -50)
                    .rotationEffect(.degrees(angle))
                    .blur(radius: isAnimation ? 0 : 16)
                
            }
            
        }
        .scaleEffect(isAnimation ? 0.4 : 0.05)
        .rotationEffect(.degrees(isAnimation ? 360 : 0))
        .onAppear {
            self.onInit()
        }
        
    }
}

//MARK: - Actions
extension SpiritAnimationView {
    
    private func onInit() {
        withAnimation(Animation.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            self.isAnimation = true
            
        }
    }
}

//MARK: - Views
extension SpiritAnimationView {
 
    @ViewBuilder
    var AnimationItemView : some View {
        
        let gradientColor = LinearGradient(
            gradient: Gradient(colors: [Color.purple.opacity(0.5),
                                        Color.blue.opacity(0.3)]),
            startPoint: .top,
            endPoint: .bottom
        )
        
        RoundedRectangle(cornerRadius: 12)
            .fill(gradientColor)
            .frame(width:120, height: 120, alignment: .center)
        
    }
    
}

#Preview {
    SpiritAnimationView()
}
