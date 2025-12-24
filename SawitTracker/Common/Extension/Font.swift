//
//  Font.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 23/12/25.
//

import SwiftUI

extension Font {
    static func bold(size: CGFloat) -> Font {
        .custom("Poppins-Bold", size: size)
    }
    
    static func medium(size: CGFloat) -> Font {
        .custom("Poppins-Medium", size: size)
    }
    
    static func regular(size: CGFloat) -> Font {
        .custom("Poppins-Regular", size: size)
    }
    
    static func semiBold(size: CGFloat) -> Font {
        .custom("Poppins-SemiBold", size: size)
    }
}
