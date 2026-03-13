//
//  ServiceModelExtensions.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import Foundation
import ServicesSampleData
import SwiftUI


extension ServiceStatus {
    var bgcolor: Color {
        switch self {
        case .active:
            return Color(#colorLiteral(red: 0.9919096828, green: 0.9426434636, blue: 0.8912900686, alpha: 1))
        case .scheduled, .completed:
            return Color(#colorLiteral(red: 0.9218072891, green: 0.9572022557, blue: 0.9259877205, alpha: 1))
        case .inProgress:
            return Color(#colorLiteral(red: 0.9072878957, green: 0.9576730132, blue: 0.9910245538, alpha: 1))
        case .urgent:
            return Color(#colorLiteral(red: 1, green: 0.8371028304, blue: 0.7982496619, alpha: 1))
        }
    }
    
    var boxColor: Color {
        switch self {
        case .active:
            return Color(#colorLiteral(red: 0.9763727784, green: 0.8534460068, blue: 0.715898931, alpha: 1))
        case .scheduled, .completed:
            return Color(#colorLiteral(red: 0.7676884532, green: 0.8889340758, blue: 0.7829679251, alpha: 1))
        case .inProgress:
            return Color(#colorLiteral(red: 0.7274379134, green: 0.8539106846, blue: 0.9544693828, alpha: 1))
        case .urgent:
            return Color(#colorLiteral(red: 0.9845753312, green: 0.6336044073, blue: 0.6094359756, alpha: 1))
        }
    }
    
    var textColor: Color {
        switch self {
        case .active:
            return Color(#colorLiteral(red: 0.6862356067, green: 0.3456100821, blue: 0.01069358829, alpha: 1))
        case .scheduled, .completed:
            return Color(#colorLiteral(red: 0.1709668338, green: 0.4521028996, blue: 0.21148628, alpha: 1))
        case .inProgress:
            return Color(#colorLiteral(red: 0.04899767786, green: 0.3774344921, blue: 0.6504377723, alpha: 1))
        case .urgent:
            return Color(#colorLiteral(red: 0.9298850894, green: 0.3386119008, blue: 0.3050370812, alpha: 1))
        }
    }
}

extension Priority {
    var color: Color {
        switch self {
        case .low:
            return Color(#colorLiteral(red: 0.7949292064, green: 0.794916153, blue: 0.3476596475, alpha: 1))
        case .medium:
            return Color(#colorLiteral(red: 0.003112955019, green: 0.3538540006, blue: 0.6390577555, alpha: 1))
        case .high:
            return Color(#colorLiteral(red: 0.03240231797, green: 0.5285758376, blue: 0.2216144204, alpha: 1))
        case .critical:
            return Color(#colorLiteral(red: 0.9298850894, green: 0.3386119008, blue: 0.3050370812, alpha: 1))
        }
    }
}

extension Service {
    var date: String {
        if let sd = Date.dateFromDateString(str: scheduledDate) {
            return dayText(from: sd)
        }
        return ""
    }
    
    private func dayText(from date: Date) -> String {
        let calendar = Calendar.current
        let time = date.toString(format: "hh:mm a")
        if calendar.isDateInToday(date) {
            return "Today, \(time)"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday, \(time)"
        } else if calendar.isDateInTomorrow(date) {
            return "Tomorrow, \(time)"
        } else {
            return date.toString()
        }
    }
}
