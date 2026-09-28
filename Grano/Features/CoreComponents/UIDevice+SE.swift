//
//  UIDevice+SE.swift
//  Grano
//
//  Created by Juliano on 28/09/26.
//


import UIKit

extension UIDevice {
    var modelIdentifier: String {
        var systemInfo = utsname()
        uname(&systemInfo)

        return withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(cString: $0)
            }
        }
    }

    var isIPhoneSE: Bool {
        switch modelIdentifier {
        case "iPhone8,4":   // iPhone SE (1st generation)
            return true

        case "iPhone12,8":  // iPhone SE (2nd generation)
            return true

        case "iPhone14,6":  // iPhone SE (3rd generation)
            return true

        default:
            return false
        }
    }
}
