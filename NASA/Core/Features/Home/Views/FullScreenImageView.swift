//
//  FullScreenImageView.swift
//  NASA
//
//  Created by Pramath S on 24/12/25.
//

import SwiftUI
struct FullScreenImageView: View {
    let url: String
    @Environment(\.dismiss) var dismiss
    @State private var scale: CGFloat = 1.0

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                AsyncImage(url: URL(string: url)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .scaleEffect(scale)
                        .gesture(
                            MagnificationGesture()
                                .onChanged { scale = $0 }
                                .onEnded {_ in
                                    if scale < 1 {
                                        withAnimation { scale = 1 }
                                    }
                                }
                        )
                } placeholder: {
                    ProgressView()
                        .tint(.white)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}

