//
//  SoundClassfier.swift
//  AirMemo (iOS)
//
//  Created by Tanshow on 2022/6/23.
//
//  Reference: https://developer.apple.com/documentation/soundanalysis/classifying_sounds_in_an_audio_stream
//
//  💡 音频分类功能的主代码和预览页面

//  实时对音频流进行分类

import Foundation
import SoundAnalysis
import SwiftUI
import AVFoundation

class SoundClassfier: ObservableObject {
  
  private var streamAnalyzer: SNAudioStreamAnalyzer
  private var audioEngine: AVAudioEngine
  private var inputBus: AVAudioNodeBus
  private var inputFormat: AVAudioFormat
  private var resultsObserver: ResultsObserver
  
  @Published var respiratoryPhase: String = ""
  @Published var percent: Double = 0
  
  private let analysisQueue = DispatchQueue(label: "com.airmemo.AnalysisQueue")
  
  
  init() {
    
    // 1. 启动 AVAudioEngine
    audioEngine = AVAudioEngine()
    inputBus = AVAudioNodeBus(0)
    inputFormat = audioEngine.inputNode.inputFormat(forBus: inputBus)
   
    
    do {
      try audioEngine.start()
      print("audioEngine start")
    } catch {
      print("AVAudioEngine 启动失败：\(error.localizedDescription)")
    }
    
    // 2. 创建流分析器
    streamAnalyzer = SNAudioStreamAnalyzer(format: inputFormat)
    
    do {
      let defaultConfig = MLModelConfiguration()
      let respiratoryPhaseClassifer = try RespiratoryPhaseClassfier(configuration: defaultConfig)
      let request = try SNClassifySoundRequest(mlModel: respiratoryPhaseClassifer.model)
      resultsObserver = ResultsObserver()
      resultsObserver.delegate = { classfication, time, percent in
        DispatchQueue.main.async {
          self.respiratoryPhase = classfication
          self.percent = percent
        }
      }
      try streamAnalyzer.add(request, withObserver: resultsObserver)
    } catch {
     
      fatalError("Model Load Failed")
    }
    
    // 加入节点
    audioEngine.inputNode.installTap(
      onBus: inputBus,
      bufferSize: 8192,
      format: inputFormat,
      block: analyzeAudio(buffer:at:)
    )
    
    
  }

  
  func analyzeAudio(buffer: AVAudioBuffer, at time: AVAudioTime) {
    analysisQueue.async {
      self.streamAnalyzer.analyze(buffer, atAudioFramePosition: time.sampleTime)
    }
  }
  
  func creatAnalyzer(audioFileURL: URL) -> SNAudioFileAnalyzer? {
    return try? SNAudioFileAnalyzer(url: audioFileURL)
  }
  
  
  
}

class ResultsObserver: NSObject, SNResultsObserving {
  
  var delegate: ((_ classification: String, _ time: Double, _ percent: Double)->Void)?
  
  override init() {
    super.init()
  }
  
  func request(_ request: SNRequest, didProduce result: SNResult) {
    // 转 result 为 classification result
    guard let result = result as? SNClassificationResult else { return }
    // 获取最高置信度的分类结果
    guard let classification = result.classifications.first else { return }
    // 获取开始时间
    let timeInSeconds = result.timeRange.start.seconds
    // 打印结果
//    let formattedTime = String(format: "%.2f", timeInSeconds)
//    print("Analysis result for audio at time: \(formattedTime)")
    
    // Convert the confidence to a percentage string.
    let percent = classification.confidence * 100.0
//    let percentString = String(format: "%.2f%%", percent)
    
    // Print the classification's name (label) with its confidence.
//    print("\(classification.identifier): \(percentString) confidence.\n")
    
    delegate?(classification.identifier, timeInSeconds, percent)
  }
  
  /// Notifies the observer when a request generates an error.
  func request(_ request: SNRequest, didFailWithError error: Error) {
    print("The the analysis failed: \(error.localizedDescription)")
  }
  
  /// Notifies the observer when a request is complete.
  func requestDidComplete(_ request: SNRequest) {
    print("The request completed successfully!")
  }
  
  deinit {
    print("ResultsObserver deinited")
  }
}




// 预览

struct SoundClassfierPlaygroundView: View {
  
  @StateObject var soundClassfier: SoundClassfier = SoundClassfier()
  
  var body: some View {
    VStack {
      Text("\(soundClassfier.respiratoryPhase)")
      Text("confidence: \(soundClassfier.percent)")
        
    }
  }
}

struct SoundClassfierPlaygourndView_Previews: PreviewProvider {
  static var previews: some View {
    SoundClassfierPlaygroundView()
  }
}

