import Foundation

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let options: [String]
    let correctIndex: Int
}

extension Question {
    static let sampleQuestions: [Question] = [
        Question(text: "Which company developed the Swift programming language?",
                 options: ["Google", "Apple", "Microsoft", "Meta"], correctIndex: 1),
        Question(text: "Which keyword is used to declare a constant in Swift?",
                 options: ["var", "const", "let", "final"], correctIndex: 2),
        Question(text: "What is the name of Apple's UI framework released in 2019?",
                 options: ["UIKit", "SwiftUI", "AppKit", "WatchKit"], correctIndex: 1),
        Question(text: "Which symbol is used for an optional type in Swift?",
                 options: ["!", "?", "*", "&"], correctIndex: 1),
        Question(text: "What does iOS stand for?",
                 options: ["Internet Operating System", "iPhone Operating System", "Internal Operating System", "Integrated Operating System"], correctIndex: 1),
        Question(text: "Which tool is used to build iOS apps?",
                 options: ["Android Studio", "VS Code", "Xcode", "Eclipse"], correctIndex: 2),
        Question(text: "In Swift, which collection stores key-value pairs?",
                 options: ["Array", "Set", "Dictionary", "Tuple"], correctIndex: 2),
        Question(text: "Which property wrapper creates state inside a SwiftUI view?",
                 options: ["@Binding", "@State", "@Published", "@Environment"], correctIndex: 1),
        Question(text: "What is the file extension of a Swift source file?",
                 options: [".sw", ".swift", ".sft", ".ios"], correctIndex: 1),
        Question(text: "Which loop repeats while a condition is true?",
                 options: ["for-in", "while", "switch", "guard"], correctIndex: 1)
    ]
}
