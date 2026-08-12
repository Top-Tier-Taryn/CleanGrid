import Foundation
import SwiftUI

enum TrashPriority: String, Decodable {
    case low
    case medium
    case high

    var color: Color {
        switch self {
        case .low: return .green
        case .medium: return .orange
        case .high: return .red
        }
    }
}

struct TrashReport: Identifiable, Decodable {
    let id: String
    let latitude: Double
    let longitude: Double
    let timeReported: String
    let priority: TrashPriority
    let title: String
    let description: String
    let imageFilename: String

    var coordinate: (Double, Double) {
        (latitude, longitude)
    }
}
