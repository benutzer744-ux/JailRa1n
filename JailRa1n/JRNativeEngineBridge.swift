
import Foundation
import UIKit
import Darwin

// JailRa1n 3.0 Developer Preview
// Native Engine Bridge
// Keine Exploit-Ausführung oder Systemänderung.

struct JRDeviceReport {
    let modelIdentifier: String
    let systemVersion: String
    let isTargetHardware: Bool
    let isTargetOSFamily: Bool
    let providerAvailable: Bool

    var summary: String {
        "Device: \(modelIdentifier) | iOS \(systemVersion) | Native provider: \(providerAvailable ? "available" : "not integrated")"
    }
}

enum JRNativeEngineError: LocalizedError {
    case providerNotIntegrated

    var errorDescription: String? {
        switch self {
        case .providerNotIntegrated:
            return "Keine geprüfte native Jailbreak-Engine integriert. Es wurden keine Systemänderungen vorgenommen."
        }
    }
}

protocol JRNativeJailbreakProvider {
    var identifier: String { get }

    func start(
        completion: @escaping (Result<Void, Error>) -> Void
    )
}

final class JRNativeEngineBridge {
    static let shared = JRNativeEngineBridge()

    // Erst nach geprüfter Integration einer
    // kompatiblen nativen Engine ersetzen.
    private let provider: (any JRNativeJailbreakProvider)? = nil

    private init() {}

    func report() -> JRDeviceReport {
        let model = Self.hardwareIdentifier()
        let os = UIDevice.current.systemVersion

        let targetHardware = [
            "iPhone10,3",
            "iPhone10,6"
        ].contains(model)

        let targetOS = [
            "16.7.15",
            "16.7.16"
        ].contains(os)

        return JRDeviceReport(
            modelIdentifier: model,
            systemVersion: os,
            isTargetHardware: targetHardware,
            isTargetOSFamily: targetOS,
            providerAvailable: provider != nil
        )
    }

    func startJailbreak(
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        guard let provider = provider else {
            completion(
                .failure(
                    JRNativeEngineError.providerNotIntegrated
                )
            )
            return
        }

        provider.start(completion: completion)
    }

    private static func hardwareIdentifier() -> String {
        var info = utsname()
        uname(&info)

        var machine = info.machine

        return withUnsafeBytes(of: &machine) { bytes in
            String(
                decoding: bytes.prefix(while: { $0 != 0 }),
                as: UTF8.self
            )
        }
    }
}
