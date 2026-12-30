import Foundation

final class QuizViewModel: ObservableObject {
    @Published var currentIndex = 0
    @Published var score = 0
    @Published var selectedIndex: Int? = nil
    @Published var isFinished = false

    let questions: [Question]

    init(questions: [Question] = Question.sampleQuestions) {
        self.questions = questions.shuffled()
    }

    var currentQuestion: Question {
        questions[currentIndex]
    }

    var progress: Double {
        Double(currentIndex) / Double(questions.count)
    }

    func select(_ index: Int) {
        guard selectedIndex == nil else { return }
        selectedIndex = index
        if index == currentQuestion.correctIndex {
            score += 1
        }
    }

    func nextQuestion() {
        selectedIndex = nil
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            isFinished = true
        }
    }

    func restart() {
        currentIndex = 0
        score = 0
        selectedIndex = nil
        isFinished = false
    }
}
