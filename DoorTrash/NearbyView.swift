import SwiftUI
import MapKit

import CoreLocation

extension Array where Element == TrashReport {
    func boundingRegion() -> MKCoordinateRegion? {
        guard !isEmpty else { return nil }

        let lats = map { $0.latitude }
        let lons = map { $0.longitude }

        guard let minLat = lats.min(),
              let maxLat = lats.max(),
              let minLon = lons.min(),
              let maxLon = lons.max() else { return nil }

        let latPadding = Swift.max(0.01, (maxLat - minLat) * 0.5)
        let lonPadding = Swift.max(0.01, (maxLon - minLon) * 0.5)

        let center = CLLocationCoordinate2D(
            latitude: (minLat + maxLat) / 2,
            longitude: (minLon + maxLon) / 2
        )

        let span = MKCoordinateSpan(
            latitudeDelta: (maxLat - minLat) + latPadding * 2,
            longitudeDelta: (maxLon - minLon) + lonPadding * 2
        )

        return MKCoordinateRegion(center: center, span: span)
    }
}

struct NearbyView: View {
    @State private var cameraPosition: MapCameraPosition = .automatic
    private var reports: [TrashReport] {
        TrashReportLoader.load(filename: "NearbyTrash1")
    }

    @ViewBuilder
    private func annotationView(for report: TrashReport) -> some View {
        Circle()
            .fill(report.priority.color)
            .frame(width: 32, height: 32)
            .overlay(Circle().stroke(.white, lineWidth: 2))
    }
    
    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(reports, id: \.id) { report in
                Marker(
                    report.description,
                    coordinate: CLLocationCoordinate2D(latitude: report.latitude, longitude: report.longitude)
                )
                                MapAnnotation(
                                    coordinate: CLLocationCoordinate2D(latitude: report.latitude,
                                                                         longitude: report.longitude)
                                ) {
                                    ZStack {
                                        Circle()
                                            .fill(report.priority.color)
                                            .frame(width: 32, height: 32)
                                            .overlay(
                                                Circle().stroke(.white, lineWidth: 2)
                                            )
                                    }
                        }
                }
        }
        .mapStyle(.hybrid)
        .frame(height: 800)
        .clipped()
        .ignoresSafeArea(edges: .top)
        .onAppear {
            if let region = reports.boundingRegion() {
                cameraPosition = .region(region)
            }
        }
    }
}

#Preview {
    NearbyView()
}
