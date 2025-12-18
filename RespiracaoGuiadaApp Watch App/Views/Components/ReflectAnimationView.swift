//
//  ReflectAnimationView.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 21/09/25.
//

import SwiftUI

struct ReflectAnimationView: View {
    
    @State var isAnimation: Bool = false
    
    private var counts: Int = 22
    private var width: CGFloat = 100
    private var height: CGFloat = 100
    
    var body: some View {
        
        ZStack {
            VStack {
                Spacer()    
                Text(isAnimation ? "Inspire" : "Expire")
                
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
            .rotationEffect(.degrees(isAnimation ? 360 : 0))
            .scaleEffect(isAnimation ? 0.4 : 0.05)
            .onAppear {
                self.onInit()
            }
            
        }
    }
}

//MARK: - Actions
extension ReflectAnimationView {
    
    private func onInit() {
        withAnimation(Animation.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            self.isAnimation = true
            
        }
    }
}

//MARK: - Views
extension ReflectAnimationView {
 
    @ViewBuilder
    var AnimationItemView : some View {
        
        let gradientColor = LinearGradient(
            gradient: Gradient(colors: [Color.green.opacity(0.8),
                                        Color.teal.opacity(0.6)]),
            startPoint: .top,
            endPoint: .bottom
        )
        
        TriangleView()
            .fill(gradientColor)
            .frame(width:120, height: 120, alignment: .center)
        
    }
    
}

struct TriangleView: Shape {
    
    func path(in rect: CGRect) -> Path {
        
        var path = Path()
        let height = rect.height
        
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        
        path.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.maxY),
                          control: CGPoint(x: rect.minX,
                                           y:rect.minY+height*0.5))
        
        path.addQuadCurve(to: CGPoint(x: rect.midX, y: rect.minY),
                          control: CGPoint(x: rect.maxX,
                                           y:rect.minY+height*0.5))
        
        return path
        
    }
    
}

#Preview {
    ReflectAnimationView()
}
