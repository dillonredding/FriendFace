import Foundation

@Observable
class Users {
    private(set) var data = [User]()

    func loadData() async {
        guard data.isEmpty else { return }

        let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json")!
        if let (data, _) = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            if let users = try? decoder.decode([User].self, from: data) {
                self.data = users
            } else {
                print("Failed to decode user data")
            }
        } else {
            print("Failed to load user data")
        }
    }

    func lookUp(_ friend: Friend) -> User? {
        return data.first { $0.id == friend.id }
    }
}
