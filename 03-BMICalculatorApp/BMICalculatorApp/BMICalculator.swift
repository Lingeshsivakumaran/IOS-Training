import Foundation
import SwiftUI

/// Pure BMI logic, kept separate from the UI so it is easy to test.
struct BMICalculator {
    let heightInCm: Double
    let weightInKg: Double

    var bmi: Double {
        let heightInMeters = heightInCm / 100
        guard heightInMeters > 0 else { return 0 }
        return weightInKg / (heightInMeters * heightInMeters)
    }

    var category: String {
        switch bmi {
        case ..<18.5: return "Underweight"
        case 18.5..<25: return "Normal"
        case 25..<30: return "Overweight"
        default: return "Obese"
        }
    }

    var advice: String {
        switch category {
        case "Underweight": return "Eat a balanced diet and consider talking to a doctor."
        case "Normal": return "Great! Keep up your healthy lifestyle."
        case "Overweight": return "Regular exercise and a balanced diet can help."
        default: return "Please consider consulting a healthcare professional."
        }
    }

    var color: Color {
        switch category {
        case "Underweight": return .blue
        case "Normal": return .green
        case "Overweight": return .orange
        default: return .red
        }
    }
}
