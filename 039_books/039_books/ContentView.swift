//
//  ContentView.swift
//  039_books
//
//  Created by Jorge Villavicencio on 24/08/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(ApplicationData.self) private var appData
    @State private var searchTerm: String = ""
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(appData.userData) { book in
                    CellBook(book: book)
                }
            }
            .navigationBarTitle(Text("Books"))
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        print("Delete Element")
                    }, label: { Image(systemName: "trash") })
                }
            }
        }.searchable(text: $searchTerm, prompt: Text("Insert Title"))
            .onChange(of: searchTerm, initial: false) { old, value in
                let search = value.trimmingCharacters(in: .whitespaces)
                appData.filterValues(search: search)
            }
    }
}

struct CellBook: View {
    let book: Book
    
    var body: some View {
        HStack (alignment: .top) {
            Image(book.cover)
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 100)
            VStack(alignment: .leading, spacing: 2) {
                Text(book.title).bold()
                Text(book.author)
                Text(book.displayYear).font(.caption)
                Spacer()
            }.padding(.top, 5)
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
