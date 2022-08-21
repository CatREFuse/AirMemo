//
//  Icon.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/4.
//

import SwiftUI

enum IconType {
  case sfsymbol, custom
}

enum IconSize: CGFloat {
  case small = 12
  case regular = 16
  case large = 24
  case xlarge = 32
  case xxlarge = 36
  case xxxlarge = 48
  case xxxxlarge = 56
}

struct Icon: View {
  
  var type: IconType = .custom
  var name: String
  var size: IconSize
  var body: some View {
    Image(name)
      .resizable()
      .renderingMode(.template)
      .frame(width: size.rawValue, height: size.rawValue)
  }

  
  init(_ name: String, size: IconSize) {
    self.type = .custom
    self.name = name
    self.size = size
  }
}

struct Icon_Previews: PreviewProvider {
  static var previews: some View {
    Icon("heart-fill", size: .xxlarge)
  }
}
