
import SwiftUI
import UIKit

struct DeviceView: View {
    @State private var batteryLevel = "Loading..."

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(spacing: 18) {

                    GlassCard {
                        VStack(spacing: 12) {
                            Image(systemName: "iphone.gen3")
                                .font(.system(size: 55))
                                .foregroundStyle(.purple)

                            Text(UIDevice.current.name)
                                .font(.title2.bold())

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

                            DeviceRow(
                                title: "Device type",
                                value: UIDevice.current.model
                            )

                            DeviceRow(
                                title: "System",
                                value: UIDevice.current.systemName
                            )

                            DeviceRow(
                                title: "iOS version",
                                value: UIDevice.current.systemVersion
                            )

                            DeviceRow(
                                title: "Battery level",
                                value: batteryLevel
                            )

                            DeviceRow(
                                title: "Low Power Mode",
                                value: ProcessInfo.processInfo.isLowPowerModeEnabled ? "On" : "Off"
                            )
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("About this device", systemImage: "info.circle")
                                .font(.headline)

                            Text("Veyra displays information made available by iOS.")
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
            updateBattery()
        }
        .onReceive(
            NotificationCenter.default.publisher(
                for: UIDevice.batteryLevelDidChangeNotification
            )
        ) { _ in
            updateBattery()
        }
    }

    private func updateBattery() {
        let level = UIDevice.current.batteryLevel

        if level >= 0 {
            batteryLevel = "\(Int(level * 100))%"
        } else {
            batteryLevel = "Unavailable"
        }
    }
}

struct DeviceRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.medium)
                .multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}
