
import SwiftUI
struct RMCharacter {
    let name: String
    let image: String
}

struct CharacterGridView: View {
    private let mockCharecters = [
            [
                "name": "Rick Sanchez",
                "image": "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
            ],
            [
                "name": "Morty Smith",
                "image": "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
            ]
        ]
    // Defining Number of Column for Grid
    
    private let colums = [
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6),
    ]
    var body: some View {
        ScrollView {
            LazyVGrid(columns: colums, spacing: 6) {
                ForEach(mockCharecters { character in
                    VStack(spacing: 2) {
                        AsyncImage(url: URL(string: character.image))
                        }
                
            }
       
            
        }
    }
}
