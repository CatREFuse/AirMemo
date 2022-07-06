//
//  SingleDataView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/4.
//

import SwiftUI

enum Arrow {
  case up, down
}

struct SingleData: Equatable {
  var title: String
  var number: String
  var unit: String
  var isPositiveChange: Bool = true
  var arrow: Arrow = .up
  var changeContent: String
  var changeCaption: String = "相比昨日"
}

struct SingleDataView: View {
  
  var data: SingleData
  
    var body: some View {
      VStack(alignment: .leading, spacing: 0) {
        Text(data.title)
          .textStyle(TextStyle.辅助)
          .textColor("TextSecondary")
        HStack(alignment: .firstTextBaseline, spacing: 4) {
          Text(data.number)
            .font(.custom("Montserrat-Semibold", size: 24))
          Text(data.unit)
            .textStyle(TextStyle.正文辅助)
        }
        HStack(spacing: 0){
          Text(data.changeContent)
          Image(data.arrow == .up ? "bx-up-arrow-alt" : "bx-down-arrow-alt")
            .resizable()
            .renderingMode(.template)
            .frame(width: 12, height: 12)
          Spacer().frame(width: 6)
          Text(data.changeCaption)
        }
        .foregroundColor(data.isPositiveChange ? .green : .red)
        .textStyle(TextStyle.最小辅助)
      }
    }
}

struct SingleDataView_Previews: PreviewProvider {
    static var previews: some View {
      SingleDataView(data: SingleData(
          title: "平均呼吸频率", number: "12", unit: "rpm", isPositiveChange: true, arrow: .down, changeContent: "1"))
    }
}
