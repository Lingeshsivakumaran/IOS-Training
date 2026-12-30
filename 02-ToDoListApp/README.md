# To-Do List App

A task manager built with **Swift** and **SwiftUI** for iOS. Tasks are saved permanently, so they are still there when you reopen the app.

## Features
- Add new tasks
- Mark tasks as completed / pending
- Swipe to delete a task
- Filter tasks: All / Pending / Done
- Data saved with `UserDefaults` + JSON (`Codable`)

## Concepts Used
- `List`, `NavigationStack`, segmented `Picker`
- `Identifiable` and `Codable` models
- `ObservableObject`, `@Published`, `@State`

## How to Run
1. Open `ToDoListApp.xcodeproj` in Xcode (15 or later).
2. Select an iPhone simulator.
3. Press **Run** (Cmd + R).
