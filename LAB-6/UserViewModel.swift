import Foundation

@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = UserService()

    func loadUsers() async {
        isLoading = true
        errorMessage = nil

        do {
            users = try await service.fetchUsers()
        } catch let error as NetworkError {
            errorMessage = error.description
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
