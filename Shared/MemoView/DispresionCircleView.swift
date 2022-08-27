//
//  RespiratoryGraphView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/8/26.
//

import SwiftUI

struct RespiratoryGraphView: View {
  var body: some View {
    TimelineView(.periodic(from: .now, by: 3.0)) {
      timeline in
      PeriodicView(date: timeline.date)
      
    }
  }
}

struct RespiratoryGraphView_Previews: PreviewProvider {
  static var previews: some View {
    RespiratoryGraphView()
    //        .preferredColorScheme(.dark)
  }
}

struct PeriodicView: View {
  
  var date: Date
  
  @StateObject var circles: DispersionCircleList = DispersionCircleList.init(circles: [
    DispersionCircle(color: .green),
    DispersionCircle(color: .green),
    DispersionCircle(color: .yellow),
    DispersionCircle(color: .purple)
  ])
  
  var body: some View {
    ZStack {
      ForEach($circles.list, id: \.id) { $circle in
        DispersionCircleView(circle: $circle)
          .onChange(of: date) { _ in
            withAnimation(.linear(duration: 8)) {
              circle.randomChange()
            }
          }
      }
    }
  }
}

struct DispersionCircle {
  
  var id: UUID = UUID()
  
  mutating func randomChange(){
    
    let C_Xmax = DispersionCircle.C_Xmax
    let C_Ymax = DispersionCircle.C_Ymax
    
    self.offset = CGSize(
      width: CGFloat.random(in: -C_Xmax...C_Xmax),
      height: CGFloat.random(in: -C_Ymax...C_Ymax))
    self.color = [Color.red, Color.green, Color.pink, Color.blue].shuffled().first!
    self.radius = CGFloat.random(in: 240...480)
    self.opacity = CGFloat.random(in: 0.7...0.9)
    self.blurRadius = CGFloat.random(in: 36...72)
    
  }
  
  
  var offset: CGSize = CGSize(
    width: CGFloat.random(in: -C_Xmax...C_Xmax),
    height: CGFloat.random(in: -C_Ymax...C_Ymax))
  var radius: CGFloat = CGFloat.random(in: 240...480)
  var color: Color = .green
  var opacity: CGFloat = CGFloat.random(in: 0.7...0.9)
  var blurRadius: CGFloat = CGFloat.random(in: 36...72)
  
  static let C_Xmax = UIScreen.main.bounds.width / 2
  static let C_Ymax = UIScreen.main.bounds.height / 2
  let C_Xmax = DispersionCircle.C_Xmax
  let C_Ymax = DispersionCircle.C_Ymax
  
  
  
}

class DispersionCircleList: ObservableObject {
  
  @Published var list: [DispersionCircle]
  
  init(circles: [DispersionCircle]) {
    self.list = circles
  }
}

struct DispersionCircleView: View {
  
  @Binding var circle: DispersionCircle
  
  var body: some View {
    Circle()
      .foregroundColor(circle.color)
      .frame(width: circle.radius, height: circle.radius, alignment: .center)
      .blur(radius: circle.blurRadius)
      .opacity(circle.opacity)
      .offset(x: circle.offset.width, y: circle.offset.height)
  }
  
}
