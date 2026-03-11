import SwiftUI
import Combine

struct ActiveView: View {
    let task: String
    let duration: Int        // minutes
    @Binding var path: [AppRoute]
    @EnvironmentObject var store: SessionStore

    @State private var timeRemaining: Int
    @State private var isPaused: Bool = false
    @State private var backgroundedAt: Date? = nil

    @Environment(\.scenePhase) private var scenePhase

    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    init(task: String, duration: Int, path: Binding<[AppRoute]>) {
        self.task     = task
        self.duration = duration
        self._path    = path
        self._timeRemaining = State(initialValue: duration * 60)
    }

    private var totalSeconds: Int { duration * 60 }

    private var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return Double(timeRemaining) / Double(totalSeconds)
    }

    private var timeString: String {
        let m = timeRemaining / 60
        let s = timeRemaining % 60
        return String(format: "%02d:%02d", m, s)
    }

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header
                HStack {
                    Button(action: giveUp) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(.textSecondary)
                    }
                    Spacer()
                    Text(task)
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.textPrimary)
                    Spacer()
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.clear)
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                Spacer()

                // MARK: Timer Dial
                HStack {
                    Spacer()
                    TimerDial(progress: progress, timeString: timeString, taskName: "", diameter: 280)
                    Spacer()
                }

                Spacer()

                // MARK: Actions
                VStack(spacing: 16) {
                    PrimaryButton(
                        title: isPaused ? "Resume" : "Pause",
                        isEnabled: true
                    ) {
                        isPaused.toggle()
                    }
                    .padding(.horizontal, 24)

                    Button("Give Up", action: giveUp)
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.textSecondary)
                }
                .padding(.bottom, 34)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .onReceive(ticker) { _ in
            guard !isPaused else { return }
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                completeSession()
            }
        }
        .onChange(of: scenePhase) { phase in
            switch phase {
            case .background:
                if !isPaused { backgroundedAt = Date() }
            case .active:
                if let bg = backgroundedAt {
                    let elapsed = Int(Date().timeIntervalSince(bg))
                    timeRemaining = max(0, timeRemaining - elapsed)
                    backgroundedAt = nil
                }
            default:
                break
            }
        }
    }

    // MARK: - Actions

    private func completeSession() {
        let session = Session(
            task: task,
            duration: duration,
            date: Date(),
            completed: true
        )
        store.add(session)
        path = [.completion(session: session)]
    }

    private func giveUp() {
        path = []
    }
}
