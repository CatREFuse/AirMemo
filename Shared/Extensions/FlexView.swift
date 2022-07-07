//
//  FlexView.swift
//  AirMemo
//
//  Created by Tanshow on 2022/6/30.
//

import SwiftUI



/// This view is responsible to lay down the given elements and wrap them into
/// multiple rows if needed.
/// This view is responsible to lay down the given elements and wrap them into
/// multiple rows if needed.
struct _FlexibleView<Data: Collection, Content: View>: View where Data.Element: Hashable {
  let availableWidth: CGFloat
  let data: Data
  let vSpacing: CGFloat
  let hSpacing: CGFloat
  let alignment: HorizontalAlignment
  let content: (Data.Element) -> Content
  @State var elementsSize: [Data.Element: CGSize] = [:]

  var body : some View {
    VStack(alignment: alignment, spacing: vSpacing) {
      ForEach(computeRows(), id: \.self) { rowElements in
        HStack(spacing: hSpacing) {
          ForEach(rowElements, id: \.self) { element in
            content(element)
              .fixedSize()
              .readSize { size in
                elementsSize[element] = size
              }
          }
        }
      }
    }
  }

  func computeRows() -> [[Data.Element]] {
    var rows: [[Data.Element]] = [[]]
    var currentRow = 0
    var remainingWidth = availableWidth

    for element in data {
      let elementSize = elementsSize[element, default: CGSize(width: availableWidth, height: 1)]

      if remainingWidth - (elementSize.width + hSpacing) >= 0 {
        rows[currentRow].append(element)
      } else {
        currentRow = currentRow + 1
        rows.append([element])
        remainingWidth = availableWidth
      }

      remainingWidth = remainingWidth - (elementSize.width + hSpacing)
    }

    return rows
  }
}

struct FlexView<Data: Collection, Content: View>: View where Data.Element: Hashable {
  @Binding var data: Data
  let hSpacing: CGFloat = 8
  let vSpacing: CGFloat = 12
  let alignment: HorizontalAlignment = .leading
  let content: (Data.Element) -> Content
  @State private var availableWidth: CGFloat = 0

  var body: some View {
    ZStack(alignment: Alignment(horizontal: alignment, vertical: .center)) {
      Color.clear
        .frame(height: 1)
        .readSize { size in
          availableWidth = size.width
        }

      _FlexibleView(
        availableWidth: availableWidth,
        data: data,
        vSpacing: vSpacing, hSpacing: hSpacing,
        alignment: alignment,
        content: content
      )
    }
  }
}

struct TestWrappedLayout_Previews: PreviewProvider {
  static var previews: some View {
    FlexView(data: .constant(["145789234759835739845","24791247", "123", "1", "2", "3", "4", "5"]), content: {
      element in
      Text("\(element)")
    })
    CommunityView()
  }
}
