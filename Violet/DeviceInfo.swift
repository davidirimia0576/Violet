import Foundation
import UIKit

struct DeviceInfo {
    static var model: String {
        UIDevice.current.model
    }

    static var systemName: String {
        UIDevice.current.systemName
    }

    static var systemVersion: String {
        UIDevice.current.systemVersion
    }

    static var deviceName: String {
        UIDevice.current.name
    }

    static var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "Prototype"
    }
}
