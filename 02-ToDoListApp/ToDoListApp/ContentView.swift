import SwiftUI

enum TaskFilter: String, CaseIterable {
    case all = "All"
    case pending = "Pending"
    case done = "Done"
}

struct ContentView: View {
    @StateObject private var store = TaskStore()
    @State private var newTaskTitle = ""
    @State private var filter: TaskFilter = .all

    private var filteredItems: [TodoItem] {
        switch filter {
        case .all: return store.items
        case .pending: return store.items.filter { !$0.isCompleted }
        case .done: return store.items.filter { $0.isCompleted }
        }
    }

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("New task...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(addTask)
                    Button("Add", action: addTask)
                        .buttonStyle(.borderedProminent)
                        .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding(.horizontal)

                Picker("Filter", selection: $filter) {
                    ForEach(TaskFilter.allCases, id: \.self) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                if filteredItems.isEmpty {
                    Spacer()
                    Text("No tasks here yet.")
                        .foregroundColor(.secondary)
                    Spacer()
                } else {
                    List {
                        ForEach(filteredItems) { item in
                            HStack {
                                Button {
                                    store.toggle(item)
                                } label: {
                                    Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(item.isCompleted ? .green : .gray)
                                }
                                .buttonStyle(.plain)

                                Text(item.title)
                                    .strikethrough(item.isCompleted)
                                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                            }
                        }
                        .onDelete { offsets in
                            store.delete(at: offsets, from: filteredItems)
                        }
                    }
                }
            }
            .navigationTitle("My Tasks")
        }
    }

    private func addTask() {
        store.add(title: newTaskTitle)
        newTaskTitle = ""
    }
}

#Preview {
    ContentView()
}
