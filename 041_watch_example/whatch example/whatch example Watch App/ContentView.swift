//
//  ContentView.swift
//  whatch example Watch App
//
//  Created by Jorge on 5/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        List {
            ForEach(0..<2) {
                
            }
        }.listStyle(CarouselListStyle())
            .navigationBarTitle(Text("NBA Draft"))
    }
    
    var background: some View {
        Rectangle().fill(Color("CardBackground"))
    }
}

#Preview {
    ContentView()
}
