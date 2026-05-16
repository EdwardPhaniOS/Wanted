//
//  ContentView.swift
//  Wanted
//
//  Created by Vinh Phan on 16/5/26.
//

import SwiftUI
import PhotosUI

struct ContentView: View {
    @State var renderedPoster: Image?
    @State var inputImage: Image?

    @State private var renderTask: Task<Void, Never>?
    @State private var photoPickerItem: PhotosPickerItem?

    @AppStorage("crime") private var crime: String = "Train Robbery, Horse Rustling, and Other Naughtiness"
    @AppStorage("reward") private var reward: String = "$500"
    @AppStorage("contact") private var contact: String = "Contact the Sheriff with any information."
    @AppStorage("paperOpacity") private var paperOpacity: Double = 0.75

    var body: some View {
        NavigationStack {
            Form {
                renderedPoster?
                    .resizable()
                    .scaledToFit()
                    .listRowInsets(.all, 0)

                Section("What's their crime?") {
                    TextField("Enter a crime", text: $crime, axis: .vertical)
                }

                Section("What's the reward?") {
                    TextField("Enter a reward", text: $reward)
                }

                Section("Who should they contact?") {
                    TextField("Enter a contact", text: $contact)
                }

                Section("Paper opacity?") {
                    Text("Opacity: \(String(format: "%.2f", paperOpacity))")
                    Slider(value: $paperOpacity)
                }

                Section {
                    PhotosPicker("Select an image", selection: $photoPickerItem, matching: .images)
                }
            }
            .onChange(of: [crime, reward, contact, String(paperOpacity)], { _, _ in
                renderTask?.cancel()
                renderTask = Task {
                    try? await Task.sleep(for: .seconds(0.3))
                    guard renderTask?.isCancelled == false else { return }
                    render()
                }
            })
            .onChange(of: photoPickerItem, { oldValue, newValue in
                Task {
                    inputImage = try await photoPickerItem?.loadTransferable(type: Image.self)
                    render()
                }
            })
            .navigationTitle("Design your poster")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(.compact)
            .scrollDismissesKeyboard(.interactively)
            .toolbar {
                if let poster = renderedPoster {
                    ShareLink(item: poster, preview: SharePreview("Wanted Poster", image: poster))
                }
            }
        }
        .task(render)
    }

    func render() {
        let imageRenderer = ImageRenderer(content: WantedPosterView(image: inputImage, crime: crime, reward: reward, contact: contact, paperOpacity: paperOpacity))
        imageRenderer.scale = 3

        if let uiImage = imageRenderer.uiImage {
            renderedPoster = Image(uiImage: uiImage)
        }
    }
}

#Preview {
    ContentView()
}
