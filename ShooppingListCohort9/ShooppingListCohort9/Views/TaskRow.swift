//
//  TaskRow.swift
//  ShoppingListCohort9
//
//  Created by Lenin Baku Cortez Hernandez on 20/06/26.
//


import SwiftUI


struct TaskRow: View {
    @Binding var task: Task
    
    var body: some View {
        HStack {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(task.isCompleted ? .green : .secondary)
                .font(.title2)
            
            Text(task.title)
                .font(.body)
                .strikethrough(task.isCompleted)
                .foregroundStyle(task.isCompleted ? .secondary : .primary)
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.15))
        )
        .opacity(task.isCompleted ? 0.5 : 1.0)
        .onTapGesture {
    
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                task.isCompleted.toggle()
            }
        }
    }
}
