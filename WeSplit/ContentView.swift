//
//  ContentView.swift
//  WeSplit
//
//  Created by Evan Macbook on 12/2/25.
//

import SwiftUI

struct ContentView: View {
    let students = ["Harry", "Harry", "Hermione", "Ron"]
    @State private var tapCount = 0
    @State private var name = ""
    var body: some View {
        Button("Tap count \(tapCount)") {
            tapCount += 1
        }
        NavigationStack {
            Form {
                Text("Hello, World!")
                Section {
                    Text("Hello, World!")
                    Text("Hello, World!")
                }
                Section {
                    TextField("Your name", text: $name)
                    Text("Hello, \(name)!")
                }
                Section {
                    ForEach(0..<3) {
                        Text("Row \($0)")
                    }
                }
                Section {
                    Picker("Select a student", selection: $name) {
                        ForEach(students, id: \.self) {
                            Text($0)
                        }
                    }
                }
            }
            // add a button
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        print("add tapped")
                    }
                }
            }
            // title
            .navigationTitle("SwiftUI")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
