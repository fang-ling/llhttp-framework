//
//  GreetingView.swift
//
//
//  Created by Fang Ling on 2024/8/31.
//

import HTMLKit
import HTMLKitComponents

struct GreetingView: View {
  var viewModel: GreetingViewModel
  
  var body: Content {
    VStack {
      Text {
        "Hello, World!"
      }
      Divider()
      Text {
        "Peer Address = \(viewModel.peerAddress)"
      }
      Text {
        "Time Interval Since 1970 = \(viewModel.timeIntervalSince1970)"
      }
    }
  }
}
