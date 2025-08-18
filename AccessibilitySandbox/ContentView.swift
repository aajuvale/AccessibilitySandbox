//
//  ContentView.swift
//  AccessibilitySandbox
//
//  Created by Ahmed Juvale on 8/17/25.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        Button("John Fitzgerald Kennedy") {
            print("Button tapped")
        }
        .accessibilityInputLabels(["John Fitzgerald Kennedy", "Kennedy", "JFK"])
        // iOS will listen for all of the values in the array and tap the button
    }
}
