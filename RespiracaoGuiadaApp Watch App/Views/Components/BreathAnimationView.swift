//
//  BreathAnimationView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 21/09/25.
//

import SwiftUI

struct BreathAnimationView: View {
    
    @State var isAnimation: Bool = false
    
    private var counts: Int = 12    
    private var width: CGFloat = 120
    private var height: CGFloat = 120
    
    var body: some View {
        
        ZStack {
            
            VStack {
                Spacer()
                TextAnimationView(isAnimation: $isAnimation)
            }
            
            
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
            .onAppear {
                self.onInit()
            }
            
        }
    }
}

//MARK: - Actions
extension BreathAnimationView {
    
    private func onInit() {
        withAnimation(Animation.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            self.isAnimation = true
            
        }
    }
}

//MARK: - Views
extension BreathAnimationView {
 
    @ViewBuilder
    var AnimationItemView : some View {
        
        let gradientColor = LinearGradient(
            gradient: Gradient(colors: [Color.cyan.opacity(0.8),
                                        Color.blue.opacity(0.6)]),
            startPoint: .top,
            endPoint: .bottom
        )
        
        Circle()
            .fill(gradientColor)
            .frame(width:120, height: 120, alignment: .center)
        
    }
    
}

#Preview {
    BreathAnimationView()
}
