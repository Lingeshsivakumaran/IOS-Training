import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CalculatorViewModel()

    private let buttons: [[String]] = [
        ["C", "+/-", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "-"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]

    var body: some View {
        VStack(spacing: 16) {
            Spacer()

            Text(viewModel.display)
                .font(.system(size: 64, weight: .light))
                .lineLimit(1)
                .minimumScaleFactor(0.4)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal)

            ForEach(buttons, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { button in
                        Button(button) { handleTap(button) }
                            .font(.title2)
                            .frame(width: button == "0" ? 156 : 72, height: 72)
                            .background(backgroundColor(for: button))
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
            }
        }
        .padding()
        .background(Color.black.ignoresSafeArea())
    }

    private func handleTap(_ button: String) {
        switch button {
        case "C": viewModel.clear()
        case "+/-": viewModel.toggleSign()
        case "%": viewModel.percent()
        case "+", "-", "×", "÷": viewModel.setOperation(button)
        case "=": viewModel.equals()
        default: viewModel.inputDigit(button)
        }
    }

    private func backgroundColor(for button: String) -> Color {
        switch button {
        case "+", "-", "×", "÷", "=": return .orange
        case "C", "+/-", "%": return .gray
        default: return Color(white: 0.2)
        }
    }
}

#Preview {
    ContentView()
}
