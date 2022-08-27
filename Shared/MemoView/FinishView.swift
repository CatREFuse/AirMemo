//
//  FinishView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/4.
//

import SwiftUI
import NetworkImage
import Charts
import SwiftUICharts

let chartStyle = ChartStyle(backgroundColor: .clear, accentColor: .orange, gradientColor: GradientColor(start: .orange, end: .blue), textColor: Color("TextMain"), legendTextColor: Color("TextTertiary"), dropShadowColor: .clear)


struct FinishView: View {
  
  var singelDataList = [
    SingleData(title: "本次学习", number: "50",unit: "张",isPositiveChange: false, arrow: .down, changeContent: "25"),
    SingleData(title: "平均呼吸频率", number: "12", unit: "rpm", arrow: .down, changeContent: "1"),
    SingleData(title: "回忆率", number: "80", unit: "%", isPositiveChange: true, arrow: .up, changeContent: "2%")
  ]
  
  var onDismiss: (() -> Void)?
  
  let data = [20, 18, 15, 14, 12, 11, 10, 10, 11, 5] as [Float]
  
    var body: some View {
      
      
      
        ScrollView {
    
          VStack(alignment: .leading, spacing: 36) {
            
            // 大标题
            HStack {
              Text("任务完成")
                .font(.system(size: 28, weight: .semibold, design: .default))
              Spacer()
              HStack(alignment: .firstTextBaseline) {
                Text(Date().getDateString(format: "dd"))
                  .font(.custom("Montserrat-Semibold",size: 30))
              
                Text(Date().getDateString(format: "MMMM YYYY"))
                  .font(.custom("Montserrat-Regular",size: 12))
              }
              .textColor("TextMain")
              .opacity(0.5)
            }
            
            // 单数据视图
            HStack {
              ForEach(self.singelDataList, id: \.title) { data in
                SingleDataView(data: data)
                if data != self.singelDataList.last { Spacer()
                  
                }
              }
            }
            
            // 图表
            VStack(spacing: 16) {
              
              HStack {
                Text("呼吸频率变化")
                  .textStyle(TextStyle.三级标题)
                Spacer()
              }
              
              ZStack {
                Chart(data: data.map({($0 - 5) / 15}))
                    .chartStyle(
                        LineChartStyle(.quadCurve, lineColor: .blue, lineWidth: 5)
                    )
                    .frame(height: 160)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 8)
                VStack {
                  HStack{
                    Text("20").frame(width: 24)
                    Rectangle().foregroundColor(Color("Divider")).frame(height: 1)
  //                  Text("20")
                  }
                  Spacer()
                  HStack{
                    Text("12.5").frame(width: 24)
                    Rectangle().foregroundColor(Color("Divider")).frame(height: 1)
  //                  Text("12.5")
                  }
                  Spacer()
                  HStack{
                    Text("5").frame(width: 24)
                    Rectangle().foregroundColor(Color("Divider")).frame(height: 1)
  //                  Text("5")
                  }
                }
                .textStyle(TextStyle.次小辅助)
                .foregroundColor(Color("TextDisable"))
              }
    
                
              ActionItem(iconName: "heart-fill", iconColor: Color.red, text: "将呼吸数据同步到 Apple 健康")
              
              
            }
            
            // 学习建议
            VStack(alignment: .leading, spacing: 8) {
              Text("学习建议")
                .textStyle(TextStyle.三级标题)
              Text("总体较平稳，开始阶段呼吸频率较高，可选择进行呼吸引导后再进行学习。")
                .textStyle(TextStyle.正文辅助)
                .textColor("TextTertiary")
            }
            .padding(0)
            
            // 更多操作
            VStack(alignment: .leading, spacing: 16) {
              Text("更多操作")
                .textStyle(TextStyle.三级标题)
              ActionItem(iconName: "wechat-fill", iconColor: .green, text: "分享到微信")
              ActionItem(iconName: "weibo-fill", iconColor: .red, text: "分享到微博")
            }
            
          
          }.padding(24)
        }
        .textColor("TextMain")
        .multilineTextAlignment(.leading)
      
      
      
    }
}

struct FinishView_Previews: PreviewProvider {
    static var previews: some View {
        FinishView()
    }
}

struct ActionItem: View {
  
  var iconName: String
  var iconColor: Color = Color.gray
  var text: String
  
  var body: some View {
    HStack(spacing: 8) {
      Icon(iconName, size: .large)
        .foregroundColor(iconColor)
      Text(text)
        .textStyle(TextStyle.辅助标题)
      Spacer()
    }
  }
}
