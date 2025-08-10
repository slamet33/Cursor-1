import Foundation

enum DashboardUIState: Equatable {
    case idle
    case loading
    case loaded([Product])
    case failure(String)
}


