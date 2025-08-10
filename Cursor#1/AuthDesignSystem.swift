import SwiftUI

enum AppColors {
    static let screenBackground = Color(.systemGroupedBackground)
    static let fieldBackground = Color(.secondarySystemBackground)
    static let outline = Color(.separator)
    static let primaryText = Color.primary
    static let secondaryText = Color.secondary
    static let primaryAction = Color.blue
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(AppColors.primaryAction)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .opacity(configuration.isPressed ? 0.9 : 1)
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

struct FormFieldLabel: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(AppColors.secondaryText)
    }
}

extension View {
    func formLabelStyle() -> some View { self.modifier(FormFieldLabel()) }
}


