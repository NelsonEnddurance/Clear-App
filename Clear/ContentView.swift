import SwiftUI

struct ContentView: View {
    @State private var path: [AppRoute] = []
    @State private var selectedTask: String? = nil
    @State private var selectedDuration: Int = 25
    @EnvironmentObject var store: SessionStore

    let tasks = ["Laundry", "Bathroom", "Kitchen", "Toilet", "Custom"]
    let durations = [15, 25, 45]

    private var canStart: Bool { selectedTask != nil }

    private var dialTimeString: String {
        String(format: "%02d:00", selectedDuration)
    }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                VStack(spacing: 0) {
                    HStack {
                        Text("Clear")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.textPrimary)
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(tasks, id: \.self) { task in
                                PillButton(title: task, isSelected: selectedTask == task) {
                                    selectedTask = task
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                    }
                    .padding(.top, 24)

                    Spacer().frame(height: 40)

                    TimerDial(progress: 0, timeString: dialTimeString, taskName: "", diameter: 280)
                        .frame(width: 280, height: 280)

                    Spacer().frame(height: 24)

                    HStack(spacing: 12) {
                        Spacer()
                        PillButton(title: "15 min", isSelected: selectedDuration == 15) { selectedDuration = 15 }
                        PillButton(title: "25 min", isSelected: selectedDuration == 25) { selectedDuration = 25 }
                        PillButton(title: "45 min", isSelected: selectedDuration == 45) { selectedDuration = 45 }
                        Spacer()
                    }

                    Spacer()

                    PrimaryButton(title: "Start Clear", isEnabled: canStart) {
                        if let task = selectedTask {
                            path.append(.active(task: task, duration: selectedDuration))
                        }
                    }
                    .padding(.horizontal, 24)

                    Button("View History") { path.append(.history) }
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.textSecondary)
                        .padding(.top, 16)
                        .padding(.bottom, 34)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .active(let task, let duration):
                    ActiveView(task: task, duration: duration, path: $path).environmentObject(store)
                case .completion(let session):
                    CompletionView(session: session, path: $path)
                case .history:
                    HistoryView().environmentObject(store)
                }
            }
        }
    }
}
