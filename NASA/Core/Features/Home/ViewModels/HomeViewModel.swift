import SwiftUI
@MainActor
final class HomeViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var apod: APOD?
    @Published var erMessage: String?
    @Published var selectedDate: Date = Date()
    
    let minDate = Calendar.current.date(from: DateComponents(year: 1995, month: 6, day: 16))!
    let maxDate = Date()

    init() {
        loadAPOD()
    }

    func loadAPOD() {
        Task {
            isLoading = true
            erMessage = nil
            do {
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd"
                let dateString = formatter.string(from: selectedDate)

                apod = try await APODService.shared.fetchAPOD(date: dateString)
            } catch {
                erMessage = "Failed to load APOD"
                apod = nil
            }
            isLoading = false
        }
    }
}

