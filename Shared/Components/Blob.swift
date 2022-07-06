//
//  Blob.swift
//  AirMemo
//
//  Created by Tanshow on 2022/7/5.
//

import Foundation
import SwiftUI

struct Blob: View {
  
  var fillColor = Color.orange.opacity(0.5)
  var strokeColor = Color.orange
  var strokeWidth = 3 as CGFloat
  
  static let animationDuration = TimeInterval(1.0)
  let timer = Timer.publish(every: Self.animationDuration, on: .main, in: .common).autoconnect()
  
  @State var minGrowth = 7
  var minGrowthProxy: Binding<Double>{
      Binding<Double>(get: {
          return Double(minGrowth)
      }, set: {
          minGrowth = Int($0.rounded())
      })
  }
  
  @State var edges = 14
  var edgesProxy: Binding<Double>{
      Binding<Double>(get: {
          return Double(edges)
      }, set: {
          edges = Int($0.rounded())
      })
  }
  
  @State var blobVector = AnimatableCGPointVector.zero
  
  var body: some View {
    let shape = BlobShape(controlPoints: blobVector)
    shape
        .fill(fillColor)
        .overlay( // overlay the shape with the same shape to create outline
            shape
                .stroke(strokeColor, lineWidth: strokeWidth)
        )
        .aspectRatio(1, contentMode: .fit)
        .onAppear {
            blobVector = BlobShape.createPoints(minGrowth: minGrowth, edges: edges)
        }
        .onReceive(timer) { _ in
          withAnimation(.linear(duration: 2.0)) {
                blobVector = BlobShape.createPoints(minGrowth: minGrowth, edges: edges)
            }
        }
    
  }
}


struct Blob_previews: PreviewProvider {
  static var previews: some View {
    Blob()
      
  }
}
