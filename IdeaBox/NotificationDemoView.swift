import SwiftUI
import UserNotifications

struct NotificationDemoView: View {
    @State private var permissionGranted = false

    
    var body: some View {
        VStack {
            Text("Local Notifications Demo")
                .font(.title)
            
            Button("Schedule Notification") {
                scheduleNotification()
            }
            .disabled(!permissionGranted)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Text("Tap button, then wait 5 seconds outside the app.")
                .font(.caption)
                .padding(.top)
        }
        .onAppear {
            requestPermission()
        }
    }
    
    // Step 1: Request permission on appear
    private func requestPermission() {
        Task {
            do {
                // TODO: 請求權限
                let granted = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
                permissionGranted = granted
            } catch {
                print("Error requesting permission: \(error.localizedDescription)")
            }
        }
    }
    
    // Step 2: Create content and trigger
    private func scheduleNotification() {
        let content = UNMutableNotificationContent()
        // TODO: 設定提醒內容
        
        // 設定通知標題
        // 解釋：這是通知跳出來時，最上方用粗體顯示的主要標題。
        content.title = "Hello World"
        
        
        // 設定通知內容
        // 解釋：這是通知的詳細訊息內容，位於標題下方。
        content.body = "Thsis is a local notification."
        
        // 設定通知音效
        // 解釋：設定當通知送達時，手機要發出的聲音。
        content.sound = .default
        
        // 設定應用程式角標 (Badge)
        // 解釋：這代表 APP icon 右上角會出現的紅色小圓點數字。
        content.badge = 1
        
        let trigger =
            UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger)

        
        // Step 3: Create and add request
        // TODO: 建立並加入通知請求

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error)")
            } else {
                print("Notification scheduled successfully!")
            }
        }
    }
}

#Preview {
    NotificationDemoView()
}
