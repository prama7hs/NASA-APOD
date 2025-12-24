import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showFullScreenImage = false
    var body: some View {
        NavigationStack {
            ZStack {
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        datePickerSection

                        if viewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 300)

                        } else if let errorMessage = viewModel.erMessage {
                            errorView(errorMessage)

                        } else if let apod = viewModel.apod {
                            mediaSection(for: apod)
                            textMetadataSection(for: apod)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("NASA APOD")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    if let shareURL = shareItem {
                        ShareLink(item: shareURL) {
                            Image(systemName: "square.and.arrow.up")
                        }
                    }
                }
            }
            .fullScreenCover(isPresented: $showFullScreenImage) {
                if let imageURL = viewModel.apod?.hdurl ?? viewModel.apod?.url {
                    FullScreenImageView(url: imageURL)
                }
            }
        }
    }
}

extension HomeView {

    private var datePickerSection: some View {
        DatePicker(
            "Select Date",
            selection: $viewModel.selectedDate,
            in: viewModel.minDate...viewModel.maxDate,
            displayedComponents: .date
        )
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
        )
        .onChange(of: viewModel.selectedDate) { oldValue,newValue in
            viewModel.loadAPOD()
        }
    }

    @ViewBuilder
    private func mediaSection(for apod: APOD) -> some View {
        if apod.mediaType == "image" {
            AsyncImage(url: URL(string: apod.url ?? "")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .onTapGesture {
                        showFullScreenImage = true
                    }
            } placeholder: {
                ProgressView().frame(height: 250)
            }

        } else if apod.mediaType == "video", let urlString = apod.url {
            Button {
                openVideoExternally(urlString)
            } label: {
                ZStack {
                    AsyncImage(url: getYouTubeThumbnail(from: urlString)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.black
                    }
                    .frame(height: 250)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 70))
                        .foregroundColor(.white)
                        .shadow(radius: 10)
                }
            }
        } else {
            Text("No media available")
                .font(.headline)
        }
    }

    private func textMetadataSection(for apod: APOD) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(apod.title)
                .font(.title3)
                .bold()

            Text(apod.explanation)
                .font(.body)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
        )
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 10) {
            Text(message)
            Button("Retry") {
                viewModel.loadAPOD()
            }
        }
        .frame(minHeight: 200)
    }

    private var shareItem: URL? {
        guard let apod = viewModel.apod else { return nil }

        if apod.mediaType == "image" {
            return URL(string: apod.hdurl ?? apod.url ?? "")
        } else if apod.mediaType == "video" {
            return URL(string: apod.url ?? "")
        }
        return nil
    }

    private func getYouTubeThumbnail(from urlString: String?) -> URL? {
        guard let urlString,
              let url = URL(string: urlString) else { return nil }

        var videoID: String?

        if url.host?.contains("youtu.be") == true {
            videoID = url.pathComponents.last
        } else if url.path.contains("/embed/") {
            videoID = url.pathComponents.last
        } else if let components = URLComponents(url: url, resolvingAgainstBaseURL: false) {
            videoID = components.queryItems?
                .first(where: { $0.name == "v" })?
                .value
        }

        guard let videoID else { return nil }
        return URL(string: "https://img.youtube.com/vi/\(videoID)/hqdefault.jpg")
    }

    private func openVideoExternally(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }

        if urlString.contains("/embed/"),
           let videoID = url.pathComponents.last {
            let watchURL = URL(string: "https://www.youtube.com/watch?v=\(videoID)")!
            UIApplication.shared.open(watchURL)
            return
        }

        UIApplication.shared.open(url)
    }
}
