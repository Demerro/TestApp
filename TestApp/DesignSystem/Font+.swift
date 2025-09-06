//
//  Font+.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 6.09.25.
//

import SwiftUI

extension Font {
    
    static let title2 = custom("YFFRARETRIAL-AlphaBlack", size: 64.0)
    static let title3 = custom("YFFRARETRIAL-AlphaBlack", size: 40.0)
    static let body = system(size: 17.0)
    static let body2 = system(size: 17.0, weight: .semibold)
    static let headline2 = system(size: 16.0, weight: .medium)
    static let baseText = system(size: 14.0)
    static let menu = system(size: 14.0, weight: .semibold)
    static let menu2 = system(size: 14.0, weight: .bold)
    static let menu3 = system(size: 14.0, weight: .semibold)
    static let menu4 = system(size: 12.0, weight: .medium)
    static let caption = system(size: 11.0)
}
