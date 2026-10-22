//
//  ContentView.swift
//  040_asyn_await
//
//  Created by Jorge Villavicencio on 15/09/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Hello, world!").padding()
        }.task(priority: .background) {
            let imageName = await loadimage(name: "image1")
            print(imageName)
        }
    }
    
    func loadimage(name: String) async -> String {
        try? await Task.sleep(nanoseconds: 3 * 1_000_000_000)

        return "Name: \(name)"
    }
}

#Preview {
    ContentView()
}
