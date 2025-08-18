//
//  ContentView.swift
//  AccessibilitySandbox
//
//  Created by Ahmed Juvale on 8/17/25.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        // One way to hide view from accessibility
//        Image(decorative: "character")

        // Another way
//        Image(.character)
//            .accessibilityHidden(true)

        // Another other way
        VStack {
            Text("Your score is")

            Text("1000")
                .font(.title)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Your score is 1000")
    }
}
