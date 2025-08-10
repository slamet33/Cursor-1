import SwiftUI
import UIKit

final class RegisterViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var phoneNumber: String = ""
    @Published var password: String = ""

    var isRegisterEnabled: Bool {
        !username.isEmpty && !email.isEmpty && !phoneNumber.isEmpty && !password.isEmpty
    }

    func register() {
        // Placeholder for next step integration
    }
}

struct RegisterView: View {
    @StateObject private var viewModel = RegisterViewModel()
    let onToggleToLogin: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AuthHeader(title: "Create account", subtitle: "Sign up to get started")

                VStack(spacing: 16) {
                    LabeledTextField(title: "Username", placeholder: "Enter your username", text: $viewModel.username, textContentType: .username)

                    LabeledTextField(title: "Email", placeholder: "Enter your email", text: $viewModel.email, keyboard: .emailAddress, textContentType: .emailAddress)

                    LabeledTextField(title: "Phone Number", placeholder: "Enter your phone number", text: $viewModel.phoneNumber, keyboard: .phonePad, textContentType: .telephoneNumber)

                    LabeledTextField(title: "Password", placeholder: "Create a password", text: $viewModel.password, textContentType: .newPassword, isSecure: true)
                }

                Button(action: { viewModel.register() }) {
                    Text("Register")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(!viewModel.isRegisterEnabled)
                .opacity(viewModel.isRegisterEnabled ? 1 : 0.6)

                Button(action: onToggleToLogin) {
                    Text("Already have an account? Login")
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
    NavigationStack { RegisterView(onToggleToLogin: {}) }
}


