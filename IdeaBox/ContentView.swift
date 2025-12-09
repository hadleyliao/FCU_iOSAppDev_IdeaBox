//
//  ContentView.swift
//  IdeaBox
//
//  Created by Harry Ng on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase

    @State private var model = IdeaModel()
    @State private var showingAddIdea = false

    var body: some View {
        TabView {
        /// MARK: Tab 加入新分頁
            // 分頁All
            Tab("All", systemImage: "list.bullet") {
                AllIdeasView(model: model, showingAddIdea: $showingAddIdea)
            }

            // 分頁Completed
            Tab("Completed", systemImage: "checkmark.circle.fill") {
                CompletedIdeasView(model: model)
            }
            
            // 分頁Notification
            Tab("Notification", systemImage: "bell") {NotificationDemoView()}
            
            // 放在這裡分頁排序效果不同
//            // 分頁Notification
//            Tab("Notification", systemImage: "bell") {NotificationDemoView()}
//            
//            // 分頁Notification
//            Tab("Notification", systemImage: "bell") {NotificationDemoView()}
            
            
            // 分頁Search（優先級高！）
            Tab("Search", systemImage: "magnifyingglass", role: .search) {
                SearchView(model: model)
            }
            
            // 放在這裡分頁排序效果不同
//            // 分頁Notification
//            Tab("Notification", systemImage: "bell") {NotificationDemoView()}
//
//            // 分頁Notification
//            Tab("Notification", systemImage: "bell") {NotificationDemoView()}
            
        }
        .sheet(isPresented: $showingAddIdea) {
            AddIdeaSheet { newIdea in
                model.addIdea(title: newIdea.title, description: newIdea.description)
            }
        }
        
        // 消除Badge
        // 當使用者打開 APP（或切換回 APP）時，自動將 APP 圖示右上角的紅色數字（Badge）歸零（消除）
        .onChange(of: scenePhase) {_, phase in
            if phase == .active{
                UNUserNotificationCenter.current().setBadgeCount(0)
            }
        }
    }
}

#Preview {
    ContentView()
}
