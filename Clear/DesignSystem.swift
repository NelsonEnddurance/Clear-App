import SwiftUI

// MARK: - Colors

extension Color {
    static let appBackground = Color(hex: "0F0F0F")
    static let appSurface    = Color(hex: "1A1A1A")
    static let appBorder     = Color(hex: "2C2C2C")
    static let textPrimary   = Color(hex: "F5F5F5")
    static let textSecondary = Color(hex: "7A7A7A")
    static let appAccent     = Color(hex: "F5A623")
    static let appAccentDark = Color(hex: "E8940F")
    static let destructive   = Color(hex: "FF453A")

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8)  & 0xFF) / 255
        let b = Double( int        & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Pill Button

struct PillButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 15, weight: isSelected ? .medium : .regular))
                .foregroundColor(isSelected ? Color(hex: "0F0F0F") : .textSecondary)
                .padding(.horizontal, 20)
                .frame(height: 36)
                .background(
                    RoundedRectangle(cornerRadius: 100)
                        .fill(isSelected ? Color.appAccent : Color.appSurface)
                        .overlay(
                            RoundedRectangle(cornerRadius: 100)
                                .strokeBorder(
                                    isSelected ? Color.clear : Color.appBorder,
                                    lineWidth: 1
                                )
                        )
                )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Primary Button

struct PrimaryButton: View {
    let title: String
    let isEnabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(isEnabled ? Color(hex: "0F0F0F") : .textSecondary)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    Group {
                        if isEnabled {
                            LinearGradient(
                                colors: [.appAccent, .appAccentDark],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        } else {
                            Color.appBorder
                        }
                    }
                )
                .cornerRadius(16)
        }
        .disabled(!isEnabled)
    }
}

// MARK: - Timer Dial

struct TimerDial: View {
    let progress: Double   // 1.0 = full, 0.0 = empty
    let timeString: String
    let taskName: String
    var diameter: CGFloat = 280

    var body: some View {
        ZStack {
            // Track ring
            Circle()
                .stroke(Color.appBorder, lineWidth: 4)
                .frame(width: diameter, height: diameter)

            // Progress arc — depletes clockwise from 12 o'clock
            Circle()
                .trim(from: 0, to: CGFloat(max(0, min(1, progress))))
                .stroke(
                    Color.appAccent,
                    style: StrokeStyle(lineWidth: 4, lineCap: .round)
                )
                .frame(width: diameter, height: diameter)
                .rotationEffect(.degrees(-90))

            // Center content
            VStack(spacing: 6) {
                if !timeString.isEmpty {
                    Text(timeString)
                        .font(.system(size: diameter * 64 / 280, weight: .thin))
                        .foregroundColor(.textPrimary)
                        .monospacedDigit()
                }
                if !taskName.isEmpty {
                    Text(taskName)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.textSecondary)
                }
            }
        }
    }
}
