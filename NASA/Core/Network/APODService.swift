import Foundation
import SwiftUI
enum NetError : Error {
    case URLFail, DecodingFail
}
final class APODService {
    static let shared = APODService()
    private init () {}
    private let apiKey = "DEMO_KEY"
    func fetchAPOD(date : String?) async throws -> APOD {
        var urlString =  "https://api.nasa.gov/planetary/apod?api_key=\(apiKey)"
        if let date {
            urlString += "&date=\(date)"
        }
        guard let url = URL(string: urlString) else {
            throw NetError.URLFail
        }
        let (data,_) = try await URLSession.shared.data(from: url)
        do{
            return try JSONDecoder().decode(APOD.self, from: data)
        } catch {
            throw NetError.DecodingFail
        }
    }
    
}
