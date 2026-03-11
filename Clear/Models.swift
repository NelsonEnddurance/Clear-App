import Foundation

// MARK: - Session Model

struct Session: Codable, Identifiable, Hashable {
    var id: UUID = UUID()
    var task: String
    var duration: Int // minutes
    var date: Date
    var completed: Bool
}

// MARK: - Navigation Routes

enum AppRoute: Hashable {
    case active(task: String, duration: Int)
    case completion(session: Session)
    case history
}

// MARK: - Session Store

class SessionStore: ObservableObject {
    @Published var sessions: [Session] = []

    private let key = "clear_sessions"

    init() { load() }

    func add(_ session: Session) {
        sessions.insert(session, at: 0)
        persist()
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(sessions) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let decoded = try? JSONDecoder().decode([Session].self, from: data)
        else { return }
        sessions = decoded
    }
}
