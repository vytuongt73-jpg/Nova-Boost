
import SwiftUI
import UIKit
import Network

@main
struct NOVORTEXBoostApp: App {
    var body: some Scene {
        WindowGroup {
            KeyGateView()
                .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Key Gate

struct KeyGateView: View {
    @State private var key = ""
    @State private var unlocked = false
    @State private var errorMessage = ""

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if unlocked {
                DashboardView()
            } else {
                VStack(spacing: 24) {
                    Spacer()

                    Image(systemName: "bolt.shield.fill")
                        .font(.system(size: 65))
                        .foregroundColor(.cyan)

                    Text("NOVORTEX BOOST")
                        .font(.system(size: 27, weight: .black))
                        .foregroundColor(.cyan)

                    Text("ENTER ACCESS KEY")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.white.opacity(0.7))

                    SecureField("Nhập key...", text: $key)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.cyan.opacity(0.7), lineWidth: 1)
                        )
                        .padding(.horizontal, 30)

                    Button {
                        if key == "BloxKid" {
                            unlocked = true
                            errorMessage = ""
                        } else {
                            errorMessage = "Key không chính xác!"
                        }
                    } label: {
                        Text("UNLOCK")
                            .fontWeight(.black)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.cyan)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 30)

                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.footnote)

                    Spacer()
                    Text("NOVORTEX • iOS EDITION")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
        }
    }
}

// MARK: - Dashboard

struct DashboardView: View {
    @StateObject private var status = DeviceStatus()

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 18) {
                        VStack(spacing: 8) {
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 38))
                                .foregroundColor(.cyan)

                            Text("NOVORTEX BOOST")
                                .font(.system(size: 25, weight: .black))
                                .foregroundColor(.cyan)

                            Text("IPHONE PERFORMANCE CENTER")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 20)

                        statusCard(
                            title: "DEVICE THERMAL",
                            value: status.thermal,
                            icon: "thermometer.medium"
                        )

                        statusCard(
                            title: "NETWORK STATUS",
                            value: status.network,
                            icon: "wifi"
                        )

                        Button {
                            status.refreshThermal()
                        } label: {
                            Label("REFRESH DEVICE STATUS", systemImage: "arrow.clockwise")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(.cyan)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.cyan.opacity(0.10))
                                .cornerRadius(12)
                        }

                        Button {
                            openRoblox()
                        } label: {
                            Label("OPEN ROBLOX", systemImage: "gamecontroller.fill")
                                .font(.system(size: 16, weight: .black))
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.cyan)
                                .cornerRadius(14)
                        }

                        moduleCard(
                            "AUTO THERMAL CARE",
                            "Theo dõi trạng thái nhiệt của iPhone. Ứng dụng không thể chủ động làm mát hoặc ép CPU/GPU."
                        )

                        moduleCard(
                            "FPS STABILITY",
                            "Gợi ý giảm tải đồ họa để Roblox chạy ổn định hơn. Không thể ép FPS từ ứng dụng bên ngoài."
                        )

                        moduleCard(
                            "CRASH GUARD",
                            "Cung cấp khuyến nghị giảm nguy cơ văng game. Không thể bảo đảm Roblox không bị crash."
                        )

                        moduleCard(
                            "TEXTURE CLEANER",
                            "iOS không cho ứng dụng này truy cập và xóa texture hoặc cache riêng của Roblox."
                        )

                        moduleCard(
                            "SMART VPN",
                            "Chưa cấu hình VPN. Cần máy chủ VPN thật và quyền Network Extension phù hợp."
                        )

                        Text("NOVORTEX BOOST • VERSION 1.0")
                            .font(.system(size: 10))
                            .foregroundColor(.gray)
                            .padding(.vertical, 15)
                    }
                    .padding(.horizontal, 18)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private func statusCard(
        title: String,
        value: String,
        icon: String
    ) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.cyan)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.gray)

                Text(value)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
            }

            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.cyan.opacity(0.25), lineWidth: 1)
        )
    }

    private func moduleCard(_ title: String, _ description: String) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Image(systemName: "checkmark.shield.fill")
                    .foregroundColor(.cyan)

                Text(title)
                    .font(.system(size: 13, weight: .black))
                    .foregroundColor(.cyan)
            }

            Text(description)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.75))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white.opacity(0.06))
        .cornerRadius(14)
    }

    private func openRoblox() {
        guard let gameURL = URL(string: "roblox://") else { return }

        UIApplication.shared.open(gameURL, options: [:]) { success in
            if !success,
               let webURL = URL(string: "https://www.roblox.com/home") {
                UIApplication.shared.open(webURL)
            }
        }
    }
}

// MARK: - Device Status

final class DeviceStatus: ObservableObject {
    @Published var thermal = "Đang kiểm tra..."
    @Published var network = "Đang kiểm tra..."

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "com.novortex.network")

    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            let result: String

            if path.status == .satisfied {
                result = path.usesInterfaceType(.wifi) ? "Wi-Fi connected" :
                         path.usesInterfaceType(.cellular) ? "Mobile data connected" :
                         "Connected"
            } else {
                result = "No connection"
            }

            DispatchQueue.main.async {
                self?.network = result
            }
        }

        monitor.start(queue: queue)
        refreshThermal()

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(thermalChanged),
            name: ProcessInfo.thermalStateDidChangeNotification,
            object: nil
        )
    }

    func refreshThermal() {
        updateThermal()
    }

    @objc private func thermalChanged() {
        DispatchQueue.main.async {
            self.updateThermal()
        }
    }

    private func updateThermal() {
        switch ProcessInfo.processInfo.thermalState {
        case .nominal:
            thermal = "Normal"
        case .fair:
            thermal = "Fair"
        case .serious:
            thermal = "Serious"
        case .critical:
            thermal = "Critical"
        @unknown default:
            thermal = "Unknown"
        }
    }

    deinit {
        monitor.cancel()
        NotificationCenter.default.removeObserver(self)
    }
}
