import SwiftUI

struct ContentView: View {
    let users = Users()

    var body: some View {
        NavigationStack {
            List(users.data) { user in
                NavigationLink(value: user) {
                    HStack {
                        Image(systemName: user.isActive ? "person.fill.checkmark" : "person.fill.xmark")
                            .foregroundStyle(user.isActive ? .primary : .secondary)
                        VStack(alignment: .leading) {
                            Text(user.name)
                                .font(.headline)
                        }
                    }
                }
            }
            .navigationTitle("FriendFace")
            .navigationDestination(for: User.self) {
                UserDetailView(user: $0)
            }
            .navigationDestination(for: Friend.self) { friend in
                if let user = users.lookUp(friend) {
                    UserDetailView(user: user)
                } else {
                    Text("Could not find a user for \(friend.name)")
                }
            }
        }
        .onAppear {
            Task {
                await users.loadData()
            }
        }
    }
}

#Preview {
    ContentView()
}
