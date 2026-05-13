import SwiftUI

extension SkillFeatureBadge {
    var color: Color {
        switch self {
        case .references:
            return .os1Info
        case .scripts:
            return .os1Success
        case .templates:
            return .os1Warning
        }
    }
}
