import SwiftData
import SwiftUI

struct ContentView: View {
    @Query var users: [User]

    @Environment(\.modelContext) var modelContext
    
    @State private var userState = UserState.any

    var showingActive: Bool {
        userState == .active || userState == .any
    }

    var showingInactive: Bool {
        userState == .inactive || userState == .any
    }

    var body: some View {
        NavigationStack {
            UsersView(showActive: showingActive, showInactive: showingInactive)
                .navigationTitle("FriendFace")
                .navigationDestination(for: User.self) {
                    UserDetailView(user: $0)
                }
                .navigationDestination(for: Friend.self) { friend in
                    if let user = lookUp(friend) {
                        UserDetailView(user: user)
                    } else {
                        Text("Could not find a user for \(friend.name)")
                    }
                }
                .toolbar {
                    Menu("Filter", systemImage: "line.3.horizontal.decrease") {
                        Picker("Filter Users", selection: $userState) {
                            Label("Show All", systemImage: "person.crop.circle")
                                .tag(UserState.any)
                            Label("Show only Active", systemImage: "person.crop.circle.badge.checkmark")
                                .tag(UserState.active)
                            Label("Show only Inactive", systemImage: "person.crop.circle.badge.xmark")
                                .tag(UserState.inactive)
                        }
                    }
                }
                .onAppear {
                    Task {
                        await loadUsers()
                    }
                }
        }
    }

    func loadUsers() async {
        guard users.isEmpty else {
            print("User data already downloaded")
            return
        }
        print("Downloading user data...")

        let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json")!
        if let (data, _) = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            if let users = try? decoder.decode([User].self, from: data) {
                for user in users {
                    modelContext.insert(user)
                }
            } else {
                print("Failed to decode user data")
            }
        } else {
            print("Failed to load user data")
        }
    }

    func lookUp(_ friend: Friend) -> User? {
        return users.first { $0.id == friend.id }
    }
}

#Preview {
    ContentView()
}
