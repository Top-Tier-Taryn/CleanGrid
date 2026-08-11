import Foundation

final class TrashReportLoader {
    static func load(filename: String) -> [TrashReport] {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("Missing \(filename).json in bundle")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([TrashReport].self, from: data)
        } catch {
            print("Failed to decode JSON:", error)
            return []
        }
    }
}
