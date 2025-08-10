import SwiftUI
import SwiftData

struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()
    @Environment(\.modelContext) private var modelContext
    let onLogout: () -> Void

    var body: some View {
        NavigationStack {
            content
                .background(AppColors.screenBackground)
                .navigationTitle("Home Living")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Logout") { logout() }
                            .foregroundStyle(AppColors.primaryAction)
                    }
                }
                .onAppear { viewModel.load() }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView().progressViewStyle(.circular)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failure(let message):
            VStack(spacing: 12) {
                Text("Failed to load products")
                    .font(.headline)
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Button("Retry") { viewModel.state = .idle; viewModel.load() }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding(.horizontal, 24)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
        case .loaded(let products):
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(products) { product in
                        ProductCard(product: product)
                            .padding(.horizontal, 16)
                    }
                }
                .padding(.vertical, 12)
            }
        }
    }

    private func logout() {
        do {
            let descriptor = FetchDescriptor<StoredCredentials>()
            if let creds = try modelContext.fetch(descriptor).first {
                modelContext.delete(creds)
                try modelContext.save()
            }
        } catch {
            print("Logout cleanup error: \(error)")
        }
        onLogout()
    }
}

private struct ProductCard: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(AppColors.fieldBackground)
                CachedAsyncImage(url: product.imageURLs.first) {
                    RoundedRectangle(cornerRadius: 16).fill(AppColors.fieldBackground)
                        .overlay(ProgressView().progressViewStyle(.circular))
                }
                .scaledToFill()
                .frame(height: 180)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }

            Text(product.title)
                .font(.headline)
                .foregroundStyle(AppColors.primaryText)

            Text("$\(String(format: "%.2f", product.price))")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppColors.primaryAction)

            Text(product.description)
                .font(.footnote)
                .foregroundStyle(AppColors.secondaryText)
                .lineLimit(3)
        }
        .padding(12)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    DashboardView(onLogout: {})
}


