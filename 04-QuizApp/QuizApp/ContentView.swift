import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = QuizViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if viewModel.isFinished {
                    resultView
                } else {
                    quizView
                }
            }
            .padding()
            .navigationTitle("Swift Quiz")
        }
    }

    private var quizView: some View {
        VStack(spacing: 20) {
            ProgressView(value: viewModel.progress)
            Text("Question \(viewModel.currentIndex + 1) of \(viewModel.questions.count)  •  Score: \(viewModel.score)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Text(viewModel.currentQuestion.text)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)

            ForEach(Array(viewModel.currentQuestion.options.enumerated()), id: \.offset) { index, option in
                Button(option) { viewModel.select(index) }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(backgroundColor(for: index))
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            if viewModel.selectedIndex != nil {
                Button(viewModel.currentIndex + 1 == viewModel.questions.count ? "See Result" : "Next Question") {
                    viewModel.nextQuestion()
                }
                .buttonStyle(.borderedProminent)
            }

            Spacer()
        }
    }

    private var resultView: some View {
        VStack(spacing: 16) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 64))
                .foregroundColor(.yellow)
            Text("Quiz Finished!")
                .font(.title)
                .fontWeight(.bold)
            Text("You scored \(viewModel.score) out of \(viewModel.questions.count)")
                .font(.title3)
            Button("Play Again") { viewModel.restart() }
                .buttonStyle(.borderedProminent)
        }
    }

    private func backgroundColor(for index: Int) -> Color {
        guard let selected = viewModel.selectedIndex else { return .blue }
        if index == viewModel.currentQuestion.correctIndex { return .green }
        if index == selected { return .red }
        return .gray
    }
}

#Preview {
    ContentView()
}
