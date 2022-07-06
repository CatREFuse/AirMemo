import Foundation
import SwiftUI

struct ExampleView: View {
    var body: some View {
        TimelineView(.periodic(from: .now, by: 3.0)) { timeline in
            QuipView(date: timeline.date)
        }
    }

    struct QuipView: View {
        @State var times = 0
        let date: Date

        var body: some View {
          ZStack {
            Text("\(times)")
                  .onChange(of: date) { _ in
                      times += 1
                }
          }
        }
    }
}

struct ExampleView_previews: PreviewProvider {
  static var previews: some View {
    ExampleView()
  }
}

class QuipDatabase: ObservableObject {
    static var sentences = [
        "There are two types of people, those who can extrapolate from incomplete data",
        "After all is said and done, more is said than done.",
        "Haikus are easy. But sometimes they don't make sense. Refrigerator.",
        "Confidence is the feeling you have before you really understand the problem."
    ]

    @Published var sentence: String = QuipDatabase.sentences[0]

    var idx = 0

    func advance() {
        idx = (idx + 1) % QuipDatabase.sentences.count

        sentence = QuipDatabase.sentences[idx]
    }
}
