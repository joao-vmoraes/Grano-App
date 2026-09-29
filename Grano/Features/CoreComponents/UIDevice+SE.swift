//
//  UIDevice+SE.swift
//  Grano
//
//  Created by Juliano on 28/09/26.
//


import UIKit

extension UIDevice {
    var modelIdentifier: String {
#if targetEnvironment(simulator)
        // Identificador do dispositivo que o Simulator está simulando
        return ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"]
            ?? "Simulator"
#else
        var systemInfo = utsname()
        uname(&systemInfo)

        return withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(cString: $0)
            }
        }
#endif
    }

    var isIPhoneSE: Bool {
        switch modelIdentifier {
        case "iPhone8,4":   // SE 1
            return true

        case "iPhone12,8":  // SE 2
            return true

        case "iPhone14,6":  // SE 3
            return true

        default:
            return false
        }
    }
}
