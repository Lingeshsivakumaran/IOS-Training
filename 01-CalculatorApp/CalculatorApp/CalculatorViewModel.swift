import Foundation

/// All calculator logic lives here, separate from the UI (MVVM pattern).
final class CalculatorViewModel: ObservableObject {
    @Published var display: String = "0"

    private var currentValue: Double = 0
    private var previousValue: Double = 0
    private var pendingOperation: String? = nil
    private var isTypingNumber = false

    func inputDigit(_ digit: String) {
        if isTypingNumber {
            if display == "0" && digit != "." {
                display = digit
            } else if digit == "." && display.contains(".") {
                return // only one decimal point allowed
            } else {
                display += digit
            }
        } else {
            display = (digit == ".") ? "0." : digit
            isTypingNumber = true
        }
        currentValue = Double(display) ?? 0
    }

    func setOperation(_ operation: String) {
        if let pending = pendingOperation, isTypingNumber {
            calculate(pending)
        } else {
            previousValue = currentValue
        }
        pendingOperation = operation
        isTypingNumber = false
    }

    func equals() {
        guard let pending = pendingOperation else { return }
        calculate(pending)
        pendingOperation = nil
        isTypingNumber = false
    }

    private func calculate(_ operation: String) {
        let result: Double
        switch operation {
        case "+": result = previousValue + currentValue
        case "-": result = previousValue - currentValue
        case "×": result = previousValue * currentValue
        case "÷": result = currentValue == 0 ? 0 : previousValue / currentValue
        default: result = currentValue
        }
        currentValue = result
        previousValue = result
        display = format(result)
    }

    func clear() {
        display = "0"
        currentValue = 0
        previousValue = 0
        pendingOperation = nil
        isTypingNumber = false
    }

    func toggleSign() {
        currentValue = -currentValue
        display = format(currentValue)
    }

    func percent() {
        currentValue = currentValue / 100
        display = format(currentValue)
    }

    private func format(_ value: Double) -> String {
        if value == value.rounded() && abs(value) < 1e15 {
            return String(Int(value))
        }
        return String(format: "%g", value)
    }
}
