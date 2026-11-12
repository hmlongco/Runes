//
//  ScrollHideBehavior.swift
//  Runes
//

import SwiftUI

/// Controls when ``SwiftUICore/View/hidesOnVerticalScroll(for:hide:)`` is allowed to hide a toolbar element.
public enum ScrollHideBehavior: Sendable {
    /// Hide on scroll in every presentation.
    case always
    /// Hide on scroll only while the enclosing `TabView` presents its tab bar as a sidebar
    /// (for example, `.sidebarAdaptable` on iPad). In any other presentation the element stays visible.
    case sidebar
}
