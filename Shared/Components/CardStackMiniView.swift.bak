//
//  CardStackMiniView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct CardStackMiniView: View {
    var body: some View {
      ZStack {
        Image("cover")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(width: 48)
          .cornerRadius(2)
          .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.05), radius: 4, x: 0, y: 4)
          .rotationEffect(.degrees(10))
        
        Image("cover")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(width: 48)
        .cornerRadius(2)
        .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.05), radius: 4, x: 0, y: 4)
        
      }
      .frame(width: 64, height: 80, alignment: .center)
    }
}

struct CardStackMiniView_Previews: PreviewProvider {
    static var previews: some View {
        CardStackMiniView()
    }
}
