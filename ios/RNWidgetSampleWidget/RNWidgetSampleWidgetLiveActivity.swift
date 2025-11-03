//
//  RNWidgetSampleWidgetLiveActivity.swift
//  RNWidgetSampleWidget
//
//  Created by Mario Barragán on 03/11/25.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct RNWidgetSampleWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct RNWidgetSampleWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: RNWidgetSampleWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension RNWidgetSampleWidgetAttributes {
    fileprivate static var preview: RNWidgetSampleWidgetAttributes {
        RNWidgetSampleWidgetAttributes(name: "World")
    }
}

extension RNWidgetSampleWidgetAttributes.ContentState {
    fileprivate static var smiley: RNWidgetSampleWidgetAttributes.ContentState {
        RNWidgetSampleWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: RNWidgetSampleWidgetAttributes.ContentState {
         RNWidgetSampleWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: RNWidgetSampleWidgetAttributes.preview) {
   RNWidgetSampleWidgetLiveActivity()
} contentStates: {
    RNWidgetSampleWidgetAttributes.ContentState.smiley
    RNWidgetSampleWidgetAttributes.ContentState.starEyes
}
