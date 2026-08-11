import SwiftUI
import MapKit
import CoreLocation

struct MapView: View {
    let reports: [TrashReport]

    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(reports) { report in
                Annotation(
                    report.description,
                    coordinate: CLLocationCoordinate2D(
                        latitude: report.latitude,
                        longitude: report.longitude
                    )
                ) {
                    annotationView(for: report)
                }
            }
        }
        .mapStyle(.hybrid)
        .clipped()
        .onAppear {
            if let region = reports.boundingRegion() {
                cameraPosition = .region(region)
            }
        }
    }

    @ViewBuilder
    private func annotationView(for report: TrashReport) -> some View {
        Circle()
            .fill(report.priority.color)
            .frame(width: 32, height: 32)
            .overlay(Circle().stroke(.white, lineWidth: 2))
    }
}

private extension Array where Element == TrashReport {
    func boundingRegion() -> MKCoordinateRegion? {
        guard !isEmpty else { return nil }

        let latitudes = map(\.latitude)
        let longitudes = map(\.longitude)

        guard let minimumLatitude = latitudes.min(),
              let maximumLatitude = latitudes.max(),
              let minimumLongitude = longitudes.min(),
              let maximumLongitude = longitudes.max() else {
            return nil
        }

        let latitudePadding = Swift.max(
            0.01,
            (maximumLatitude - minimumLatitude) * 0.5
        )
        let longitudePadding = Swift.max(
            0.01,
            (maximumLongitude - minimumLongitude) * 0.5
        )

        return MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: (minimumLatitude + maximumLatitude) / 2,
                longitude: (minimumLongitude + maximumLongitude) / 2
            ),
            span: MKCoordinateSpan(
                latitudeDelta: (maximumLatitude - minimumLatitude) + latitudePadding * 2,
                longitudeDelta: (maximumLongitude - minimumLongitude) + longitudePadding * 2
            )
        )
    }
}

#Preview {
    MapView(reports: TrashReportLoader.load(filename: "NearbyTrash1"))
}
