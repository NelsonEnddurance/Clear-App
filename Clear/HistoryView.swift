import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var store: SessionStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {

                // MARK: Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                    }
                    Spacer()
                    Text("History")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.textPrimary)
                    Spacer()
                    // Balance spacer
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.clear)
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 24)

                // MARK: Summary Card
                HStack(spacing: 0) {
                    VStack(spacing: 4) {
                        Text("\(store.sessions.count)")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.textPrimary)
                        Text("Total Sessions")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.textSecondary)
                    }
                    .frame(maxWidth: .infinity)

                    Rectangle()
                        .fill(Color.appBorder)
                        .frame(width: 1, height: 48)

                    VStack(spacing: 4) {
                        Text({
                            let total = store.sessions.reduce(0) { $0 + $1.duration }
                            let h = total / 60
                            let m = total % 60
                            if h > 0 && m > 0 { return "\(h)h \(m)m" }
                            if h > 0 { return "\(h)h" }
                            return "\(m)m"
                        }())
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.textPrimary)
                        Text("Total Time")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 20)
                .padding(.horizontal, 24)
                .overlay(
                    Rectangle()
                        .fill(Color.appBorder)
                        .frame(height: 1),
                    alignment: .bottom
                )

                // MARK: Content
                if store.sessions.isEmpty {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("No sessions yet")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(.textSecondary)
                        Spacer()
                    }
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: 0) {
                            ForEach(store.sessions) { session in
                                HistoryRow(session: session)
                                    .padding(.horizontal, 24)
                            }
                        }
                    }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

// MARK: - History Row

struct HistoryRow: View {
    let session: Session

    private var dateLabel: String {
        let f = DateFormatter()
        f.dateFormat = "MMM d"
        return f.string(from: session.date)
    }

    var body: some View {
        HStack(spacing: 0) {
            Text(dateLabel)
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(.textSecondary)
                .frame(width: 52, alignment: .leading)

            Spacer()

            Text(session.task)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.textPrimary)

            Spacer()

            Text("\(session.duration)m")
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.appAccent)
                .frame(width: 40, alignment: .trailing)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .overlay(
            Rectangle()
                .fill(Color.appBorder)
                .frame(height: 1),
            alignment: .bottom
        )
    }
}
