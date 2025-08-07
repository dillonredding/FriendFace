import SwiftData
import SwiftUI

struct UsersView: View {
    @Query var users: [User]

    var body: some View {
        List(users) { user in
            NavigationLink(value: user) {
                HStack {
                    Image(systemName: user.isActive
                          ? "person.crop.circle.badge.checkmark"
                          : "person.crop.circle.badge.xmark")
                        .foregroundStyle(user.isActive ? .primary : .secondary)
                    VStack(alignment: .leading) {
                        Text(user.name)
                            .font(.headline)
                    }
                }
            }
        }
    }

    init(showActive: Bool, showInactive: Bool) {
        _users = Query(
            filter: #Predicate<User> { user in
                (showActive && user.isActive) || (showInactive && !user.isActive)
            },
            sort: [SortDescriptor(\.name)]
        )
    }
}

#Preview {
    UsersView(showActive: true, showInactive: true)
}
