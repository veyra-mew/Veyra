import SwiftUI
import UIKit

struct DeviceView: View {
    @State private var batteryLevel = "Loading..."
    @State private var availableStorage = "Checking..."
    @State private var batteryState = "Unknown"

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(spacing: 18) {
                    GlassCard {
                        VStack(spacing: 12) {
                            Image(systemName: "iphone.gen3")
                                .font(.system(size: 55))
                                .foregroundStyle(VeyraTheme.accent(for: "Midnight"))

                            Text(UIDevice.current.name)
                                .font(.title2.bold())
                                .multilineTextAlignment(.center)

                            Text("Device overview")
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 18) {
                            Text("DEVICE INFORMATION")
                                .font(.caption.bold())
                                .tracking(1.5)
                                .foregroundStyle(.secondary)

                            DeviceRow(title: "Device type", value: UIDevice.current.model)
                            DeviceRow(title: "System", value: UIDevice.current.systemName)
                            DeviceRow(title: "iOS version", value: UIDevice.current.systemVersion)
                            DeviceRow(title: "Battery level", value: batteryLevel)
                            DeviceRow(title: "Battery state", value: batteryState)
                            DeviceRow(
                                title: "Low Power Mode",
                                value: ProcessInfo.processInfo.isLowPowerModeEnabled ? "On" : "Off"
                            )
                            DeviceRow(title: "Available storage", value: availableStorage)
                            DeviceRow(
                                title: "Thermal state",
                                value: thermalStateDescription
                            )
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Privacy & limitations", systemImage: "lock.shield")
                                .font(.headline)

                            Text("Veyra only displays information exposed through public iOS APIs. iOS does not provide ordinary apps with unrestricted access to battery health, exact hardware identifiers or system-level controls.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Device")
        .toolbarColorScheme(.dark, for: .navigationBar)
        .onAppear {
            UIDevice.current.isBatteryMonitoringEnabled = true
            updateDeviceDetails()
        }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.batteryLevelDidChangeNotification)) { _ in
            updateBattery()
        }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.batteryStateDidChangeNotification)) { _ in
            updateBattery()
        }
        .onReceive(NotificationCenter.default.publisher(for: ProcessInfo.powerStateDidChangeNotification)) { _ in
            updateDeviceDetails()
        }
    }

    private var thermalStateDescription: String {
        switch ProcessInfo.processInfo.thermalState {
        case .nominal: return "Normal"
        case .fair: return "Fair"
        case .serious: return "Serious"
        case .critical: return "Critical"
        @unknown default: return "Unknown"
        }
    }

    private func updateDeviceDetails() {
        updateBattery()

        do {
            let attributes = try FileManager.default.attributesOfFileSystem(forPath: NSHomeDirectory())
            if let free = attributes[.systemFreeSize] as? NSNumber {
                let formatter = ByteCountFormatter()
                formatter.countStyle = .file
                availableStorage = formatter.string(fromByteCount: free.int64Value)
            } else {
                availableStorage = "Unavailable"
            }
        } catch {
            availableStorage = "Unavailable"
        }
    }

    private func updateBattery() {
        let level = UIDevice.current.batteryLevel
        batteryLevel = level >= 0 ? "\(Int(level * 100))%" : "Unavailable"

        switch UIDevice.current.batteryState {
        case .charging: batteryState = "Charging"
        case .full: batteryState = "Fully charged"
        case .unplugged: batteryState = "On battery"
        case .unknown: batteryState = "Unknown"
        @unknown default: batteryState = "Unknown"
        }
    }
}

struct DeviceRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer(minLength: 12)

            Text(value)
                .fontWeight(.medium)
                .multilineTextAlignment(.trailing)
                .textSelection(.enabled)
        }
        .font(.subheadline)
    }
}
