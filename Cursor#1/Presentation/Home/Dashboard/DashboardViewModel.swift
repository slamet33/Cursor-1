import Foundation

final class DashboardViewModel: ObservableObject {
    @Published var state: DashboardUIState = .idle

    private let getProducts: GetProductsUseCase

    init(getProducts: GetProductsUseCase = AppDependencies.getProductsUseCase) {
        self.getProducts = getProducts
    }

    @MainActor
    func load() {
        guard case .idle = state else { return }
        state = .loading
        Task {
            do {
                let products = try await getProducts.execute()
                await MainActor.run { self.state = .loaded(products) }
            } catch {
                await MainActor.run { self.state = .failure(error.localizedDescription) }
            }
        }
    }
}


