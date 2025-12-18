//
//  MenuData.swift
//  RespiracaoGuiadaApp Watch App
//
//  Created by Cleverson Fukuoka on 24/08/25.
//

import Foundation
import Combine

final class MenuData: ObservableObject {
    
    enum Section: String, CaseIterable {
        case spirit = "spirit"
        case breath = "breath"
        case reflect = "reflect"
    }
    
    let section: Section
    
    var title: String {
        switch section {
        case .spirit:
            return "Espírito"
        case .breath:
            return "Respiração"
        case .reflect:
            return "Reflexão"
        }
    }
    
    var icon: String {
        switch section {
        case .spirit:
            return "figure.mind.and.body"
        case .breath:
            return "aqi.medium"
        case .reflect:
            return "wind"
        }
    }
    
    var description: String {
        switch section {
        case .spirit:
            return """
                Descubra o poder da meditação para o espírito.
                Silencie o mundo lá fora e ouça a voz que vive dentro de você. A meditação acalma a mente, eleva o espírito e fortalece a conexão com seu eu interior.
                """
        case .breath:
            return """
                Respirar é se reconectar. 
                A cada inspiração, você acolhe a vida. A cada expiração, você...
                Respirar com consciência acalma o corpo, aquieta a mente e...
                """
        case .reflect:
            return """
                Refletir é iluminar o espírito.
                Quando você silencia o mundo e olha para dentro, encontra respostas que estavam escondidas no ruído.
                A reflexão na meditação te ajuda a entender suas emoções, escolhas e caminhos.
                Não se trata de julgar, mas de observar com amor e consciência.
                """
        }
    }
    
    @Published var timerInt = 1
    
    var timerStr: String {
        return timerInt == 1 ? "1 minuto" : "\(timerInt) minutos"
    }
    
    init(section: Section) {
        self.section = section
        self.timerInt = PreferenceManager.shared.getTimer(section: section) ?? 1
    }
    
    
    public func setTimer(timer: Int) {
        
        self.timerInt = timer
        PreferenceManager.shared.setTimer(section: self.section, timer: timer)
        
    }
    
}
