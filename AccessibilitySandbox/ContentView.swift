//
//  ContentView.swift
//  AccessibilitySandbox
//
//  Created by Ahmed Juvale on 8/17/25.
//

import SwiftUI

struct ContentView: View {
    let pictures = [
        "ales-krivec-15949",
        "galina-n-189483",
        "kevin-horstmann-141705",
        "nicolas-tissot-335096"
    ]

    let labels = [
        "Tulips",
        "Frozen Tree Buds",
        "Sunflowers",
        "Fireworks"
    ]

    @State
    private var selectedPicture = Int.random(in: 0...3)

    var body: some View {
        // Image ver, not ideal because button is preferred over onTapGesture
//        Image(pictures[selectedPicture])
//            .resizable()
//            .scaledToFit()
//            .onTapGesture {
//                selectedPicture = Int.random(in: 0...3)
//            }
//            .accessibilityLabel(labels[selectedPicture])
//            .accessibilityAddTraits(.isButton)
//            .accessibilityRemoveTraits(.isImage)

        // Button ver, removes excess code for better, more accurate voiceover
        Button {
            selectedPicture = Int.random(in: 0...3)
        } label: {
            Image(pictures[selectedPicture])
                .resizable()
                .scaledToFit()
        }
        .accessibilityLabel(labels[selectedPicture])
    }
}
