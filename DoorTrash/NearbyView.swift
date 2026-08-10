//
//  NearbyCleanupMapView.swift
//  NearbyCleanup
//
//  Interactive map view matching the "Nearby Cleanup" screen:
//  - Map / List toggle
//  - Search bar + Filters button
//  - Custom trash-can pins with colored count badges
//  - User location pulse
//  - "Locate me" floating button
//
//  Requires: iOS 17+, MapKit, SwiftUI
//

import SwiftUI
import MapKit
import CoreLocation

// MARK: - Model

struct CleanupIssue: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let coordinate: CLLocationCoordinate2D
    let helpersNeeded: Int
    let severity: Severity

    enum Severity {
        case low, medium, high

        /// Badge color, matching the screenshot's green/orange/red scale.
        var badgeColor: Color {
            switch self {
            case .low: return Color(red: 0.30, green: 0.62, blue: 0.30)      // green
            case .medium: return Color(red: 0.85, green: 0.55, blue: 0.10)   // amber/orange
            case .high: return Color(red: 0.78, green: 0.20, blue: 0.20)     // red
            }
        }
    }

    // MARK: Hashable / Equatable
    // CLLocationCoordinate2D doesn't conform to Hashable, so we base
    // equality/hash on `id` alone — that's all Map's selection needs.
    static func == (lhs: CleanupIssue, rhs: CleanupIssue) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - Sample Data

extension CleanupIssue {
    // Sample pins scattered around downtown Newark, NJ
    // (center reference: 40.7357° N, 74.1724° W).
    static let sampleData: [CleanupIssue] = [
        CleanupIssue(title: "Overflowing Trash Can",
                     coordinate: CLLocationCoordinate2D(latitude: 40.7340, longitude: -74.1725),
                     helpersNeeded: 8, severity: .high),
        CleanupIssue(title: "Litter in the Park",
                     coordinate: CLLocationCoordinate2D(latitude: 40.7357, longitude: -74.1754),
                     helpersNeeded: 3, severity: .medium),
        CleanupIssue(title: "Illegal Dumping",
                     coordinate: CLLocationCoordinate2D(latitude: 40.7374, longitude: -74.1684),
                     helpersNeeded: 2, severity: .medium),
        CleanupIssue(title: "Scattered Recycling",
                     coordinate: CLLocationCoordinate2D(latitude: 40.7382, longitude: -74.1740),
                     helpersNeeded: 5, severity: .medium),
        CleanupIssue(title: "Broken Glass Cluster",
                     coordinate: CLLocationCoordinate2D(latitude: 40.7327, longitude: -74.1748),
                     helpersNeeded: 2, severity: .low)
    ]
}

// MARK: - Main View

struct NearbyCleanupMapView: View {

    enum ViewMode { case map, list }

    @State private var viewMode: ViewMode = .map
    @State private var searchText: String = ""
    @State private var showFilters: Bool = false
    @State private var selectedIssue: CleanupIssue?

    // Centered on downtown Newark, New Jersey.
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 40.7357, longitude: -74.1724),
            span: MKCoordinateSpan(latitudeDelta: 0.012, longitudeDelta: 0.012)
        )
    )

    @StateObject private var locationManager = UserLocationManager()

    let issues: [CleanupIssue] = CleanupIssue.sampleData

    var body: some View {
        VStack(spacing: 0) {
            header
            searchAndFilterBar

            if viewMode == .map {
                mapSection
            }

            issueListSection
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: Header

    private var header: some View {
        HStack {
            Image(systemName: "line.3.horizontal")
                .font(.title3)
            Spacer()
            Text("Nearby Cleanup")
                .font(.headline)
            Spacer()
            Image(systemName: "slider.horizontal.3")
                .font(.title3)
        }
        .padding(.horizontal)
        .padding(.top, 8)
        .padding(.bottom, 4)
    }

    // MARK: Map / List toggle + search + filters

    private var searchAndFilterBar: some View {
        VStack(spacing: 10) {
            // Segmented Map/List toggle
            HStack(spacing: 0) {
                toggleButton(title: "Map View", systemImage: "map.fill", mode: .map)
                toggleButton(title: "List View", systemImage: "list.bullet", mode: .list)
            }
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Search + Filters
            HStack(spacing: 10) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Search location", text: $searchText)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                Button {
                    showFilters = true
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "line.3.horizontal.decrease")
                        Text("Filters")
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.separator), lineWidth: 1)
                    )
                }
                .foregroundStyle(.primary)
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
        .sheet(isPresented: $showFilters) {
            FiltersSheet()
        }
    }

    private func toggleButton(title: String, systemImage: String, mode: ViewMode) -> some View {
        let isSelected = viewMode == mode
        return Button {
            withAnimation(.easeInOut(duration: 0.2)) { viewMode = mode }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                Text(title)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isSelected ? Color.green : Color.clear)
            .foregroundStyle(isSelected ? .white : .primary)
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(3)
    }

    // MARK: Map

    private var mapSection: some View {
        ZStack(alignment: .bottomTrailing) {
            Map(position: $cameraPosition, selection: $selectedIssue) {
                // User location pulse (blue dot with halo)
                if let userCoordinate = locationManager.currentCoordinate {
                    Annotation("You", coordinate: userCoordinate) {
                        UserLocationPulse()
                    }
                }

                // Cleanup issue pins with count badges
                ForEach(issues) { issue in
                    Annotation(issue.title, coordinate: issue.coordinate, anchor: .bottom) {
                        IssuePinView(issue: issue)
                            .onTapGesture {
                                selectedIssue = issue
                            }
                    }
                    .tag(issue)
                }
            }
            .mapStyle(.standard(elevation: .flat))
            .frame(height: 340)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal)

            // "Locate me" floating button
            Button {
                recenterOnUser()
            } label: {
                Image(systemName: "location.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.primary)
                    .padding(12)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
            }
            .padding(.trailing, 28)
            .padding(.bottom, 16)
        }
        .padding(.bottom, 12)
        .onAppear { locationManager.requestLocation() }
    }

    private func recenterOnUser() {
        guard let coordinate = locationManager.currentCoordinate else { return }
        withAnimation {
            cameraPosition = .region(
                MKCoordinateRegion(
                    center: coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            )
        }
    }

    // MARK: Nearby Issues list

    private var issueListSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Nearby Issues")
                    .font(.title3.bold())
                Spacer()
                Menu {
                    Button("Nearest") {}
                    Button("Most Urgent") {}
                    Button("Most Recent") {}
                } label: {
                    HStack(spacing: 4) {
                        Text("Sort: Nearest")
                        Image(systemName: "chevron.down")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)

            ScrollView {
                LazyVStack(spacing: 14) {
                    ForEach(issues) { issue in
                        IssueRowCard(issue: issue)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }
}

// MARK: - Custom Pin View

/// A trash-can pin with a colored badge showing how many helpers are needed,
/// matching the map markers in the screenshot.
struct IssuePinView: View {
    let issue: CleanupIssue

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(issue.badgeColorForPin)
                    .frame(width: 34, height: 34)
                Image(systemName: "trash.fill")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .overlay(alignment: .topTrailing) {
                Text("\(issue.helpersNeeded)")
                    .font(.caption2.bold())
                    .foregroundStyle(.white)
                    .frame(width: 20, height: 20)
                    .background(issue.severity.badgeColor, in: Circle())
                    .overlay(Circle().stroke(.white, lineWidth: 2))
                    .offset(x: 10, y: -10)
            }

            Triangle()
                .fill(issue.badgeColorForPin)
                .frame(width: 12, height: 8)
                .offset(y: -2)
        }
    }
}

private extension CleanupIssue {
    /// The pin body uses a neutral green like the reference screenshot's trash-can markers.
    var badgeColorForPin: Color { Color(red: 0.30, green: 0.62, blue: 0.30) }
}

/// Small downward-pointing triangle used as the pin's tail.
struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

// MARK: - User Location Pulse

struct UserLocationPulse: View {
    @State private var animate = false

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.blue.opacity(0.25))
                .frame(width: animate ? 60 : 30, height: animate ? 60 : 30)
                .animation(.easeOut(duration: 1.6).repeatForever(autoreverses: false), value: animate)

            Circle()
                .fill(Color.blue)
                .frame(width: 16, height: 16)
                .overlay(Circle().stroke(.white, lineWidth: 3))
        }
        .onAppear { animate = true }
    }
}

// MARK: - Issue Row Card (for the list beneath the map)

struct IssueRowCard: View {
    let issue: CleanupIssue

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.tertiarySystemFill))
                .frame(width: 88, height: 88)
                .overlay {
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                }
                .overlay(alignment: .topLeading) {
                    Text(severityLabel)
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(issue.severity.badgeColor, in: Capsule())
                        .padding(6)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(issue.title)
                    .font(.subheadline.bold())
                Label("0.2 mi away", systemImage: "mappin.and.ellipse")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("Reported recently")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                Spacer(minLength: 4)

                HStack {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("\(issue.helpersNeeded)")
                            .font(.subheadline.bold())
                            .foregroundStyle(issue.severity.badgeColor)
                        Text("Need Help")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button("Claim Cleanup") {}
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.green, in: RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(10)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14))
    }

    private var severityLabel: String {
        switch issue.severity {
        case .low: return "Low"
        case .medium: return "Medium"
        case .high: return "High"
        }
    }
}

// MARK: - Filters Sheet (placeholder)

struct FiltersSheet: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Severity") {
                    Toggle("High", isOn: .constant(true))
                    Toggle("Medium", isOn: .constant(true))
                    Toggle("Low", isOn: .constant(true))
                }
                Section("Distance") {
                    Text("Within 1 mile")
                }
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
        }
        .presentationDetents([.medium])
    }
}

// MARK: - Location Manager

final class UserLocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()

    // Defaults to downtown Newark, NJ so the pulse dot has a sensible
    // starting point before a real location comes back (e.g. in the
    // Simulator with no location set, or while permission is pending).
    @Published var currentCoordinate: CLLocationCoordinate2D? =
        CLLocationCoordinate2D(latitude: 40.7357, longitude: -74.1724)

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestLocation() {
        manager.requestWhenInUseAuthorization()
        manager.requestLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentCoordinate = locations.last?.coordinate
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // Fall back gracefully; the map still shows issue pins without the user pulse.
        print("Location error: \(error.localizedDescription)")
    }
}

// MARK: - Preview

#Preview {
    NearbyCleanupMapView()
}
