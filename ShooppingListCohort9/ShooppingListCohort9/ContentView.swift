//
//  ContentView.swift
//  ShoppingListCohort9
//
//  Created by Lenin Baku Cortez Hernandez on 20/06/26.
//


import SwiftUI

struct ContentView: View {
    
    // Challenge 1
    @State private var tasks: [Task] = [
        Task(title: "Go to the gym"),
        Task(title: "Go to work"),
        Task(title: "Go eat"),
        Task(title: "Clean my room"),
        Task(title: "Listen to music"),
        Task(title: "Go for a walk"),
        Task(title: "Spend time with family"),
        Task(title: "Get coffee with friends"),
        Task(title: "Watch a series")
    ]
    
    // holds what the user types
    @State private var newTaskTitle: String = ""
    
    var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    var body: some View {
        VStack(spacing: 16) {
            
            // progress header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("My Task")
                        .font(.title)
                        .bold()
                    
                    Spacer()
                    
                    Text("\(completedCount)/\(tasks.count)")
                        .foregroundStyle(.secondary)
                }
                
                ProgressView(value: Double(completedCount), total: Double(tasks.count))
            }
            .padding(.horizontal)
            
            // input area to add new tasks
            HStack {
                TextField("New task...", text: $newTaskTitle)
                    .textFieldStyle(.roundedBorder)
                
                Button("Add") {
                    withAnimation(.easeInOut) {
                        tasks.append(Task(title: newTaskTitle))
                    }
                    newTaskTitle = ""
                }
                .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding(.horizontal)
            
            // Challenge 2
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach($tasks) { $task in
                        TaskRow(task: $task)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
