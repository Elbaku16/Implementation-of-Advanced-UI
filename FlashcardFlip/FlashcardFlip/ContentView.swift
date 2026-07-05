//
//  ContentView.swift
//  FlashcardFlip
//
//  Created by Lenin Baku Cortez Hernandez on 29/06/26.
//

import SwiftUI

struct Card {
    let question: String
    let answer: String
}

struct ContentView: View {
    
    let cards = [
        Card(question: "Who will win the 2026 World Cup?", answer: "Mexico"),
        Card(question: "Who is the richest person in the world?", answer: "Elon Musk"),
        Card(question: "What is better, burger or pizza?", answer: "Burger")
    ]
    
    @State private var currentIndex = 0
    @State private var isFlipped = false
    
    var body: some View {
        ZStack {
            Color.gray
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                
                Text("Flashcards")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        // CARD COLOR -> first color is the back (flipped), second is the front
                        .fill(isFlipped ? Color.green : Color.black)
                        .frame(width: 300, height: 200)
                    
                    Text(isFlipped ? cards[currentIndex].answer : cards[currentIndex].question)
                        .font(.title2)
                        .foregroundColor(.white)
                        .bold()
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                        .padding(.horizontal, 30)
                        .frame(width: 300)
                        .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                        .transition(.scale.combined(with: .opacity))
                        .id(isFlipped)
                }
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                .animation(.spring(), value: isFlipped)
                .onTapGesture {
                    withAnimation {
                        isFlipped.toggle()
                    }
                }
                
                HStack(spacing: 40) {
                    Button("Previous") {
                        withAnimation {
                            isFlipped = false
                            if currentIndex > 0 {
                                currentIndex -= 1
                            }
                        }
                    }
                    
                    Button("Next") {
                        withAnimation {
                            isFlipped = false
                            if currentIndex < cards.count - 1 {
                                currentIndex += 1
                            }
                        }
                    }
                }
                .tint(.brown)
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
