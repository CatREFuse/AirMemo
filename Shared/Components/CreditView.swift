//
//  CreditView.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/7/1.
//

import SwiftUI

struct CreditView: View {
  
  let price: Price
  
  var body: some View {
    HStack(spacing: 4) {
      Image("coin-line")
        .renderingMode(.template)
        .resizable()
        .frame(width: 16, height: 16, alignment: .center)
      Text(price == .free ? "免费" : "\(price.getCredit())")
        .textStyle(TextStyle.次小辅助)
    }
    .foregroundColor(Color("TextTertiary"))
  }
}

struct CreditView_Previews: PreviewProvider {
  static var previews: some View {
    CreditView(price: .credit(amount: 12))
  }
}
