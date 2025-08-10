import SwiftUI
import UIKit

final class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var state: LoginUIState = .idle

    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase = AppDependencies.loginUseCase) {
        self.loginUseCase = loginUseCase
    }

    var isLoginEnabled: Bool {
        !email.isEmpty && !password.isEmpty && !isLoading
    }

    var isLoading: Bool {
        if case .loading = state { return true }
        return false
    }

    @MainActor
    func login() {
        guard isLoginEnabled else { return }
        state = .loading
        let email = self.email
        let password = self.password
        Task {
            do {
                let tokens = try await loginUseCase.execute(email: email, password: password)
                await MainActor.run { self.state = .success(tokens) }
            } catch {
                let message: String
                if let http = error as? HTTPError {
                    message = "Login failed (\(http.statusCode))."
                } else if let url = error as? URLError {
                    message = "Network error: \(url.localizedDescription)"
                } else {
                    message = error.localizedDescription
                }
                await MainActor.run { self.state = .failure(message) }
            }
        }
    }
}

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    let onToggleToRegister: () -> Void
    var onLoginSuccess: ((AuthTokens) -> Void)? = nil

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AuthHeader(title: "Welcome back", subtitle: "Please sign in to continue")

                VStack(spacing: 16) {
                    LabeledTextField(title: "Email", placeholder: "Enter your email", text: $viewModel.email, keyboard: .emailAddress, textContentType: .emailAddress)

                    LabeledTextField(title: "Password", placeholder: "Enter your password", text: $viewModel.password, textContentType: .password, isSecure: true)
                }

                Button(action: { viewModel.login() }) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(!viewModel.isLoginEnabled)
                .opacity(viewModel.isLoginEnabled ? 1 : 0.6)

                switch viewModel.state {
                case .idle: EmptyView()
                case .loading:
                    ProgressView().progressViewStyle(.circular)
                case .success(let tokens):
                    Text("Logged in")
                        .font(.footnote)
                        .foregroundStyle(.green)
                        .textSelection(.enabled)
                        .onAppear { onLoginSuccess?(tokens) }
                case .failure(let message):
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                Button(action: onToggleToRegister) {
                    Text("Register")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(AppColors.primaryAction)
                }
                .padding(.top, -8)

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 32)
        }
        .scrollIndicators(.never)
        .background(AppColors.screenBackground)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { LoginView(onToggleToRegister: {}) }
}


