import Foundation

enum AppDependencies {
    static let networkClient: NetworkClient = URLSessionNetworkClient()
    static let authRepository: AuthRepository = AuthRepositoryImpl(client: networkClient)
    static let loginUseCase: LoginUseCase = DefaultLoginUseCase(repository: authRepository)
    static let productRepository: ProductRepository = ProductRepositoryImpl(client: networkClient)
    static let getProductsUseCase: GetProductsUseCase = DefaultGetProductsUseCase(repository: productRepository)
}


