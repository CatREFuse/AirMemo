//
//  HomeView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/14.
//

import SwiftUI

struct HomeView: View {
  
  @State var showMemoView = false
  
  @StateObject var taskItemsModel = TaskItemsModel()
  
  var taskItems: [TaskItem] {
    get {
      taskItemsModel.taskItems
    }
  }
  
  @State var showCardTypein = false
  
  var body: some View {
    
    
    NavigationView {
      ScrollView {
        
        VStack(spacing: 32) {
          
          // 大标题
          HStack (spacing: 0){
            Text("Air")
              .foregroundStyle(LinearGradient(
                gradient: Gradient(stops: [
                  .init(color: Color(#colorLiteral(red: 0.47265625, green: 0.7316408157348633, blue: 0.9375, alpha: 1)), location: 0),
                  .init(color: Color(#colorLiteral(red: 0.014513850212097168, green: 0.6653164625167847, blue: 0.8708333373069763, alpha: 1)), location: 1)]),
                startPoint: UnitPoint(x: 0.044943759289271634, y: 0.7134829978516906),
                endPoint: UnitPoint(x: 0.9719100800773834, y: 0.29213477392528686)))
            Text("Memo")
              .foregroundColor(Color("TextMain"))
            Spacer()
          }
          .font(.custom("Montserrat-Bold", size: 36))
          
          // Hero 区
           
          HeroView()
            .frame(maxWidth: .infinity)
            .onTapGesture {
              self.showCardTypein = true
            }
            .fullScreenCover(isPresented: $showCardTypein, content: {
              CardTypeinMarkdownView(onDismiss: {self.showCardTypein = false}) 
            })
          
          
          // 小标题
          VStack(spacing: 24) {
            HStack {
              Text("今日任务")
                .font(.system(size: 24, weight: .medium))
              Spacer()
              Text("完成所有任务后可打卡")
                .font(.system(.subheadline))
                .foregroundColor(.gray)
            }
            
            ForEach(taskItems, id: \.uuid) { item in
              TaskItemView(taskItem: item)
                .onTapGesture {
                  showMemoView = true
                }
              .fullScreenCover(isPresented: $showMemoView, content: MemoView.init)
            }
            
            
          }
        }
        .padding(.horizontal, 24)
        .offset(y: -72)
    
        
      }
      .background(Color("BgBase"))
      .navigationTitle("AirMemo")
    }
    
  }
}


struct HomeView_Previews: PreviewProvider {
  static var previews: some View {
    Group {
      ContentView()
        .preferredColorScheme(.dark)
      ContentView()
        .preferredColorScheme(.dark)
    }
  }
}
