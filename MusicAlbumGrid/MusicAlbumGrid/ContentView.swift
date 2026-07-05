//
//  ContentView.swift
//  MusicAlbumGrid
//
//  Created by Lenin Baku Cortez Hernandez on 01/07/26.
//

import SwiftUI

struct Album: Identifiable {
    var id = UUID()
    let title: String
    let artist: String
    let image: String
}

struct AlbumCard: View {
    let album: Album
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.2))
            
            VStack {
                Image(album.image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 120)
                    .clipped()
                    .cornerRadius(8)
                
                Text(album.title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(album.artist)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .frame(height: 220)
        .frame(maxWidth: .infinity)
    }
}

struct ContentView: View {
    
    let albums = [
        Album(title: "Atrevido", artist: "Trueno", image: "atrevido"),
        Album(title: "Cosa Nuestra", artist: "Rauw Alejandro", image: "cosanuestra"),
        Album(title: "Data", artist: "Tainy", image: "data"),
        Album(title: "Un Verano Sin Ti", artist: "Bad Bunny", image: "unveranosinti"),
        Album(title: "Oscuro Extasis", artist: "Wos", image: "oscuro extasis"),
        Album(title: "Purpose", artist: "Justin Bieber", image: "purpose"),
        Album(title: "Starboy", artist: "The Weeknd", image: "starboy"),
        Album(title: "Utopia", artist: "Travis Scott", image: "utopia")
    ]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading) {
                    
                    HStack {
                        Text("My Albums")
                            .font(.title)
                            .bold()
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("\(albums.count) albums")
                            .foregroundColor(.red)
                    }
                    .padding(.horizontal)
                    
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(albums) { album in
                            AlbumCard(album: album)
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
