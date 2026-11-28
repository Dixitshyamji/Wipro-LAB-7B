import SwiftUI

struct UserDetailView: View {
    let user: User

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                headerSection
                infoSections
            }
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.accentColor)
            Text(user.name)
                .font(.title2)
                .fontWeight(.bold)
            Text("@\(user.username)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 24)
    }

    private var infoSections: some View {
        VStack(spacing: 16) {
            DetailSection(title: "Contact") {
                DetailRow(icon: "envelope.fill", label: "Email", value: user.email)
                DetailRow(icon: "phone.fill", label: "Phone", value: user.phone)
                DetailRow(icon: "globe", label: "Website", value: user.website)
            }

            DetailSection(title: "Address") {
                DetailRow(icon: "mappin.circle.fill", label: "Street", value: "\(user.address.street), \(user.address.suite)")
                DetailRow(icon: "building.2.fill", label: "City", value: user.address.city)
                DetailRow(icon: "number", label: "Zipcode", value: user.address.zipcode)
                DetailRow(icon: "location.fill", label: "Coordinates", value: "\(user.address.geo.lat), \(user.address.geo.lng)")
            }

            DetailSection(title: "Company") {
                DetailRow(icon: "briefcase.fill", label: "Name", value: user.company.name)
                DetailRow(icon: "quote.bubble.fill", label: "Catch Phrase", value: user.company.catchPhrase)
                DetailRow(icon: "chart.line.uptrend.xyaxis", label: "BS", value: user.company.bs)
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 24)
    }
}

struct DetailSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.bottom, 4)
            content()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct DetailRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.accentColor)
                .frame(width: 20)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.body)
            }
        }
    }
}
