import SwiftUI

struct ProfileView: View {
    @Environment(\.colorScheme) private var systemColorScheme
    @State private var forcedScheme: ColorScheme? = nil

    @State private var usernameInput: String = ""
    @State private var ageInput: String = ""
    @State private var bioInput: String = ""
    @State private var locationInput: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Toggle(isOn: Binding(
                get: { (forcedScheme ?? systemColorScheme) == .dark },
                set: { isDark in
                    forcedScheme = isDark ? .dark : .light
                }
            )) {
                Text("Dark Mode")
            }
            .padding(.horizontal)

            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 120, height: 120)
                .foregroundColor(.gray)

            VStack(alignment: .leading, spacing: 12) {
                Text("Username").font(.headline)
                TextField("Enter your username...", text: $usernameInput)
                    .textFieldStyle(.roundedBorder)

                Text("Age").font(.headline)
                TextField("Enter your age...", text: $ageInput)
                    .textFieldStyle(.roundedBorder)

                Text("Bio").font(.headline)
                TextField("Enter your bio...", text: $bioInput)
                    .textFieldStyle(.roundedBorder)

                Text("Location").font(.headline)
                TextField("Enter your location...", text: $locationInput)
                    .textFieldStyle(.roundedBorder)

                Button("Save") {
                    let profile: [String: Any] = [
                        "username": usernameInput,
                        "age": ageInput,
                        "bio": bioInput,
                        "location": locationInput
                    ]
                    UserDefaults.standard.set(profile, forKey: "profile")
                }
                .buttonStyle(.borderedProminent)
                .padding(.top)
            }
            .padding()
        }
        .preferredColorScheme(forcedScheme)
        .onAppear {
            if let profile = UserDefaults.standard.dictionary(forKey: "profile") {
                usernameInput = profile["username"] as? String ?? ""
                ageInput = profile["age"] as? String ?? ""
                bioInput = profile["bio"] as? String ?? ""
                locationInput = profile["location"] as? String ?? ""
            }
        }
    }
}

#Preview {
    ProfileView()
}
