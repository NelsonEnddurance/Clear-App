import SwiftUI

struct CompletionView: View {
    let session: Session
    @Binding var path: [AppRoute]

    @State private var checkmarkVisible = false

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Title section (mirrors header weight of other screens)
                VStack(spacing: 8) {
                    Text("Session Complete")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.textPrimary)

                    Text("Great work")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.textSecondary)
                }
                .padding(.top, 20)

                Spacer()

                // MARK: Timer Dial with checkmark overlay
                HStack {
                    Spacer()
                    ZStack {
                        TimerDial(progress: 0, timeString: "", taskName: "")

                        Image(systemName: "checkmark")
                            .font(.system(size: 44, weight: .medium))
                            .foregroundColor(.textPrimary)
                            .scaleEffect(checkmarkVisible ? 1 : 0)
                            .animation(
                                .spring(response: 0.45, dampingFraction: 0.6),
                                value: checkmarkVisible
                            )
                    }
                    Spacer()
                }

                Spacer()

                // MARK: Summary Card
                SummaryCard(task: session.task, duration: session.duration)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 8)

                // MARK: Actions
                VStack(spacing: 16) {
                    PrimaryButton(title: "Start New Session", isEnabled: true) {
                        path = []
                    }
                    .padding(.horizontal, 24)

                    Button("View History") {
                        path = [.history]
                    }
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.textSecondary)
                }
                .padding(.top, 24)
                .padding(.bottom, 34)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            checkmarkVisible = true
        }
    }
}

// MARK: - Summary Card

struct SummaryCard: View {
    let task: String
    let duration: Int

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(task)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.textPrimary)

                Text("Completed")
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.textSecondary)
            }

            Spacer()

            Text("\(duration)m")
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.appAccent)
        }
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(Color.appSurface)
        .cornerRadius(16)
    }
}
