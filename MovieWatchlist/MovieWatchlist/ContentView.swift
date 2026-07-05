//
//  ContentView.swift
//  MovieWatchlist
//
//  Created by Lenin Baku Cortez Hernandez on 05/07/26.
//

import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let genre: String
    let year: Int
    let color: Color
    let image: String
    var isWatched: Bool = false
}

struct MovieCard: View {
    @Binding var movie: Movie
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(movie.color)
            
            VStack(spacing: 8) {
                Image(movie.image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 140)
                    .clipped()
                    .cornerRadius(8)
                
                Text(movie.title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                Text(movie.genre)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
                
                Text(String(movie.year))
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding()
            
            if movie.isWatched {
                Image(systemName: "checkmark.circle.fill")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .background(Circle().fill(Color.green))
            }
        }
        .frame(height: 260)
        .frame(maxWidth: .infinity)
        .opacity(movie.isWatched ? 0.4 : 1.0)
        .animation(.easeInOut, value: movie.isWatched)
        .onTapGesture {
            withAnimation {
                movie.isWatched.toggle()
            }
        }
    }
}

struct ContentView: View {
    
    @State private var movies: [Movie] = [
        Movie(title: "Puss in Boots", genre: "Animation", year: 2022, color: Color(red: 0.55, green: 0.12, blue: 0.12), image: "Gatoconbotas"),
        Movie(title: "Get Out", genre: "Horror", year: 2017, color: Color(red: 0.12, green: 0.12, blue: 0.12), image: "Huye"),
        Movie(title: "Interstellar", genre: "Science Fiction", year: 2014, color: Color(red: 0.12, green: 0.23, blue: 0.37), image: "Interstellar"),
        Movie(title: "Marty Supreme", genre: "Sports", year: 2025, color: Color(red: 0.43, green: 0.29, blue: 0.16), image: "MartySupreme"),
        Movie(title: "Grown Ups", genre: "Comedy", year: 2010, color: Color(red: 0.31, green: 0.64, blue: 0.82), image: "Son como ni;os"),
        Movie(title: "Spider-Man: No Way Home", genre: "Action", year: 2021, color: Color(red: 0.65, green: 0.12, blue: 0.12), image: "SpidermanNoWayHome"),
        Movie(title: "Everything Everywhere All at Once", genre: "Drama", year: 2022, color: Color(red: 0.78, green: 0.16, blue: 0.16), image: "TodoEnTodasPartes"),
        Movie(title: "Toy Story 3", genre: "Adventure", year: 2010, color: Color(red: 0.36, green: 0.66, blue: 0.90), image: "Toystory3")
    ]
    
    @State private var newTitle: String = ""
    @State private var newGenre: String = ""
    
    // computed property Noot a state counte,r
    var watchedCount: Int {
        movies.filter { $0.isWatched }.count
    }
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            Color(red: 0.06, green: 0.09, blue: 0.12)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    
                    // header
                    HStack {
                        Text("My Watchlist")
                            .font(.title)
                            .bold()
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("\(movies.count) movies")
                            .foregroundColor(Color(red: 0.0, green: 0.66, blue: 0.83))
                    }
                    .padding(.horizontal)
                    
                    // progress bar
                    VStack(alignment: .leading, spacing: 8) {
                        ProgressView(value: Double(watchedCount), total: Double(movies.count))
                            .tint(Color(red: 0.0, green: 0.66, blue: 0.83))
                            .animation(.easeInOut, value: watchedCount)
                        
                        Text("\(watchedCount) of \(movies.count) watched")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.horizontal)
                    
                    // add movie form
                    HStack {
                        TextField("Title", text: $newTitle)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Genre", text: $newGenre)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Add") {
                            withAnimation {
                                movies.append(Movie(title: newTitle, genre: newGenre, year: 2026, color: .gray, image: ""))
                            }
                            newTitle = ""
                            newGenre = ""
                        }
                        .disabled(newTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                        .tint(Color(red: 0.0, green: 0.66, blue: 0.83))
                    }
                    .padding(.horizontal)
                    
                    // movie grid
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach($movies) { $movie in
                            MovieCard(movie: $movie)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
