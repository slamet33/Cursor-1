import SwiftUI

struct CachedAsyncImage: View {
    let url: URL?
    let placeholder: () -> AnyView

    init(url: URL?, @ViewBuilder placeholder: @escaping () -> some View) {
        self.url = url
        self.placeholder = { AnyView(placeholder()) }
    }

    var body: some View {
        if let url {
            AsyncImage(url: url, transaction: Transaction(animation: .easeInOut)) { phase in
                switch phase {
                case .empty:
                    placeholder()
                case .success(let image):
                    image.resizable()
                case .failure:
                    placeholder()
                @unknown default:
                    placeholder()
                }
            }
        } else {
            placeholder()
        }
    }
}


