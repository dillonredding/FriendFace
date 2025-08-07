import SwiftUI

struct UserDetailView: View {
    let user: User

    var body: some View {
        List {
            Section {
                Label(user.company, systemImage: "building.2")
                Label(user.email, systemImage: "envelope")
                Label(user.registered.formatted(date: .long, time: .shortened), systemImage: "person.badge.clock")
            }

            Section("Address") {
                Text(user.address)
            }

            Section("Friends") {
                ForEach(user.friends) { friend in
                    NavigationLink(value: friend) {
                        Text(friend.name)
                    }
                }
            }
        }
        .navigationTitle(user.name)
    }
}

#Preview {
    NavigationStack {
        UserDetailView(
            user: User(
                id: UUID(),
                isActive: false,
                name: "Alford Rodriguez",
                age: 21,
                company: "Imkan",
                email: "alfordrodriguez@imkan.com",
                address: "907 Nelson Street, Cotopaxi, South Dakota, 5913",
                about: "Occaecat consequat elit aliquip magna laboris dolore laboris sunt officia adipisicing reprehenderit sunt. Do in proident consectetur labore. Laboris pariatur quis incididunt nostrud labore ad cillum veniam ipsum ullamco. Dolore laborum commodo veniam nisi. Eu ullamco cillum ex nostrud fugiat eu consequat enim cupidatat. Non incididunt fugiat cupidatat reprehenderit nostrud eiusmod eu sit minim do amet qui cupidatat. Elit aliquip nisi ea veniam proident dolore exercitation irure est deserunt.",
                registered: .now,
                tags: ["cillum", "consequat", "deserunt", "nostrud", "eiusmod", "minim", "tempor"],
                friends: [
                    .init(id: UUID(), name: "Hawkins Patel"),
                    .init(id: UUID(), name: "Jewel Sexton"),
                    .init(id: UUID(), name: "Berger Robertson"),
                ]
            )
        )
    }
}
