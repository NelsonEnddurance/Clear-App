import SwiftUI

struct CompletionView: View {
    let session: Session
    @Binding var path: [AppRoute]

    @State private var checkmarkVisible = false

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            // Dial pinned to true screen centre
            ZStack {
                TimerDial(progress: 1, timeString: "", taskName: "")
                Image(systemName: "checkmark")
                    .font(.system(size: 44, weight: .medium))
                    .foregroundColor(.textPrimary)
                    .scaleEffect(checkmarkVisible ? 1 : 0)
                    .animation(.spring(response: 0.45, dampingFraction: 0.6), value: checkmarkVisible)
            }

            // Title and actions float independently at top and bottom
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    Text("\(session.task) cleared")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Text("Great work")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.textSecondary)
                }
                .padding(.top, 20)
                .padding(.horizontal, 24)

                Spacer()

                VStack(spacing: 16) {
                    PrimaryButton(title: "Start New Session", isEnabled: true) { path = [] }
                        .padding(.horizontal, 24)
                    Button("View History") { path = [.history] }
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.textSecondary)
                }
                .padding(.bottom, 34)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { checkmarkVisible = true }
    }
}
