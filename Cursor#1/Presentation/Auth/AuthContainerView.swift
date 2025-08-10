import SwiftUI
import SwiftData

struct AuthContainerView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var isShowingLogin: Bool = true
    @State private var isAuthenticated: Bool = false

    var body: some View {
        Group {
            if isAuthenticated {
                DashboardView(onLogout: { isAuthenticated = false })
                    .transition(.opacity)
            } else {
                NavigationStack {
                    Group {
                        if isShowingLogin {
                            LoginView(onToggleToRegister: { isShowingLogin = false }, onLoginSuccess: handleLoginSuccess)
                                .transition(.opacity.combined(with: .move(edge: .trailing)))
                        } else {
                            RegisterView(onToggleToLogin: { isShowingLogin = true })
                                .transition(.opacity.combined(with: .move(edge: .leading)))
                        }
                    }
                    .animation(.easeInOut, value: isShowingLogin)
                }
            }
        }
        .background(AppColors.screenBackground.ignoresSafeArea())
        .task { await restoreSessionIfAvailable() }
    }

    private func handleLoginSuccess(_ tokens: AuthTokens) {
        do {
            let creds = StoredCredentials(accessToken: tokens.accessToken, refreshToken: tokens.refreshToken)
            modelContext.insert(creds)
            try modelContext.save()
        } catch {
            print("Failed to save credentials: \(error)")
        }
        isAuthenticated = true
    }

    private func restoreSessionIfAvailable() async {
        do {
            let descriptor = FetchDescriptor<StoredCredentials>()
            let existing = try modelContext.fetch(descriptor)
            if existing.first != nil { isAuthenticated = true }
        } catch {
            print("Failed to load credentials: \(error)")
        }
    }
}

#Preview {
    AuthContainerView()
}


