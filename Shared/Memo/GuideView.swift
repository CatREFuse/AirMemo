//
//  GuideView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/5.
//

import SwiftUI

struct ParticlesDestiantion {
  var polarSize: PolarSize
  var width: CGFloat
}





struct GuideView: View {
  
  @State var isInhale = true
  @State var times = 0
  
  var onDismiss: () -> Void
  
  
  var body: some View {
    
    ZStack {
      
      TimelineView(.periodic(from: .now, by: 3.0)) { timeline in
        ZStack {
          BlobsView(date: timeline.date, isInhale: $isInhale)
          ParticlesView(date: timeline.date, isInhale: $isInhale)
        }
        
      }
      
      _ControlView(isInhale: $isInhale, onDismiss: onDismiss)
    }
    
    
  }
  
  
}


var fnEnd = { ParticlesDestiantion(polarSize: PolarSize(radius: CGFloat.random(in: 0...1100), angle: CGFloat.random(in: 0...360)), width: CGFloat.random(in: 60...120)) }

var fnStart = { ParticlesDestiantion(polarSize: PolarSize(radius: CGFloat.random(in: 0...30), angle: CGFloat.random(in: 0...360)), width: CGFloat.random(in: 0...10)) }

let particlesCount = 75

struct ParticlesView: View {
  
  let date: Date
  
  @Binding var isInhale: Bool
  
  @State var particlesDestinationList = getArrayFromFn(
    fn: { ParticlesDestiantion(polarSize: PolarSize(radius: 0, angle: 0), width: 10) },
    count: particlesCount
  )
  
  @State var particlesOpacityList = getArrayFromFn(fn: { CGFloat.random(in: 0...0.3) }, count: particlesCount)
  
  @State var particlesWidthList = getArrayFromFn(fn: { CGFloat.random(in: 5...15) }, count: particlesCount)
  
  @State var times = 0
  
  var body: some View {
    ZStack {
      
      
      ForEach((0...particlesCount - 1), id: \.self) { index in
        Circle()
          .frame(width: particlesWidthList[index])
          .foregroundColor(Color("Sky500").opacity(particlesOpacityList[index]))
          .offset(x: particlesDestinationList[index].polarSize.size.width, y: particlesDestinationList[index].polarSize.size.height)
        
      }
      
      Text("\(times)")
        .opacity(0)
        .onChange(of: date, perform: {
          date in
          
          times += 1
          self.isInhale.toggle()
          withAnimation(.easeInOut(duration: 3)) {
            self.particlesDestinationList = self.isInhale ? getArrayFromFn(fn: fnStart, count: particlesCount) : getArrayFromFn(fn: fnEnd, count: particlesCount)
          }
          
        })
      
      
    }
    
  }
}

struct BlobsView: View {
  
  let date: Date
  
  @Binding var isInhale: Bool
  
  @State var width = 10 as CGFloat
  
  var blobOpacityList: [CGFloat] = [0.41, 0.3, 0.4, 0.2, 0.1]
  
  @State var widthList: [CGFloat] = {
    var buffer: [CGFloat] = []
    for i in 0...4 {
      buffer.append(300 + CGFloat.random(in: -15...15))
    }
    return buffer
  }()
  
  var body: some View {
    ZStack {
      ForEach(0...4, id: \.self){ index in
        
        Blob(fillColor: .clear, strokeColor: Color("Sky500").opacity(blobOpacityList[index]) ,strokeWidth: 4)
          .frame(width: widthList[index])
        
      }
      .onChange(of: isInhale, perform: { _ in
        withAnimation(.easeInOut(duration: 3)) {
          self.widthList =  !isInhale ? getArrayFromFn(fn: { CGFloat.random(in: 0...50) }, count: 5 ) :
          getArrayFromFn(fn: { CGFloat.random(in: 285...315) }, count: 5)
        }
      })
    }
    
  }
}

struct GuideView_Previews: PreviewProvider {
  static var previews: some View {
    GuideView(onDismiss: {})
  }
}

struct _ControlView: View {
  
  @Binding var isInhale: Bool
  
  var onDismiss: () -> Void
  
  var body: some View {
    VStack {
      Spacer().frame(height: 0.2 * UIScreen.main.bounds.height)
      Text(isInhale ? "吸气" : "呼气")
        .font(.system(size: 24, weight: .regular, design: .rounded))
        .textColor("Sky500")
      Spacer()
      Button(action: { onDismiss() }, label: {
        Text("好了")
          .textColor("Sky500")
      })
    }
  }
}
