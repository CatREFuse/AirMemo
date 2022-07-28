import Foundation
import SwiftUI

extension CGSize {
    // Returns the polar coordinates of the center of the rectangle.
    var polarSize: PolarSize {
      return AirMemo.polarSize(size: self)
    }
}

struct PolarSize {
    let radius: CGFloat
    let angle: CGFloat
}

func polarSize(size: CGSize) -> PolarSize {
    let radius = sqrt(size.width * size.width + size.height * size.height)
    let angle = atan2(size.height, size.width)
    return PolarSize(radius: radius, angle: angle)
}

extension PolarSize {
    // Returns the Cartesian coordinates of the center of the rectangle.
    
    var size: CGSize {
        get {
        return CGSize(width: radius * cos(angle), height: radius * sin(angle))}
    }
}
