//
//  TimerManager.swift
//  RespiracaoGuiadaApp
//
//  Created by Cleverson Fukuoka on 16/12/25.
//

import Foundation
import Combine
import SwiftUI

final class TimeManager: ObservableObject {
    
    @Published var timeRemaining: Int = 0
    @Published var isRunning: Bool = true
    private var totalSeconds: Int
    private var onComplete: (() -> Void) = {}
    
    private var cancellable: AnyCancellable?
    
    var progress: CGFloat {
        1 - CGFloat(timeRemaining) / CGFloat(totalSeconds)
    }
    
    var timer: String {
        let minutos = self.timeRemaining / 60
        let seconds = self.timeRemaining % 60
        
        return String(format: "%02d:%02d", minutos, seconds)
        
    }
        
    init(minutos: Int,
         onComplete: @escaping() -> Void) {
     
        self.timeRemaining = minutos * 60
        self.totalSeconds = minutos * 60
        self.onComplete = onComplete
        
        self.startTimer()
    }
    
    private func startTimer() {
        
        self.cancellable = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                
                guard let self = self, isRunning else { return }
                
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.isRunning = false
                    cancellable?.cancel()
                    self.onComplete()
                }
                
            }
        
    }
    
}
