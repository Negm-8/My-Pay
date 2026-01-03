//
//  SmartAlertsView.swift
//  MyPay
//
//  Created by abdallah negm on 07/11/2025.
//

import SwiftUI

struct SmartAlertsView: View {
    @State private var alerts: [FinancialAlert] = []
    @State private var budgetLimit: Double = 5000
    @State private var currentSpending: Double = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                if alerts.isEmpty {
                    emptyAlertsView
                } else {
                    alertsListView
                }
            }
            .navigationTitle("التنبيهات الذكية")
            .onAppear {
                loadAlerts()
                startBudgetMonitoring()
            }
        }
    }
    
    private var emptyAlertsView: some View {
        VStack(spacing: 20) {
            Image(systemName: "bell.slash")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("لا توجد تنبيهات")
                .font(.title2)
                .foregroundColor(.white)
            
            Text("سيتم إعلامك بأي تنبيهات مهمة")
                .font(.body)
                .foregroundColor(.white.opacity(0.7))
        }
    }
    
    private var alertsListView: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(alerts) { alert in
                    AlertCard(alert: alert)
                }
            }
            .padding()
        }
    }
    
    private func loadAlerts() {
        // محاكاة بيانات التنبيهات
        alerts = [
            FinancialAlert(
                type: .budgetExceeded,
                title: "تجاوز الميزانية",
                message: "لقد تجاوزت ميزانيتك الشهرية بمقدار 500 جنيه",
                date: Date(),
                isRead: false
            ),
            FinancialAlert(
                type: .unusualSpending,
                title: "إنفاق غير معتاد",
                message: "لاحظنا زيادة في إنفاقك على التسوق هذا الأسبوع",
                date: Date().addingTimeInterval(-3600),
                isRead: true
            ),
            FinancialAlert(
                type: .savingsGoal,
                title: "هدف الادخار",
                message: "أنت على بعد 2000 جنيه من تحقيق هدف ادخارك",
                date: Date().addingTimeInterval(-7200),
                isRead: true
            )
        ]
    }
    
    private func startBudgetMonitoring() {
        // مراقبة الميزانية تلقائياً
        // في التطبيق الحقيقي بتكون مرتبطة بقاعدة البيانات
    }
    
    private func checkForBudgetAlerts() {
        if currentSpending > budgetLimit {
            let newAlert = FinancialAlert(
                type: .budgetExceeded,
                title: "تجاوز الميزانية",
                message: "لقد تجاوزت ميزانيتك! الإنفاق الحالي: \(Int(currentSpending)) جنيه",
                date: Date(),
                isRead: false
            )
            
            if !alerts.contains(where: { $0.id == newAlert.id }) {
                alerts.insert(newAlert, at: 0)
                
                // إشعار محلي
                sendLocalNotification(title: newAlert.title, body: newAlert.message)
            }
        }
    }
    
    private func sendLocalNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
}

struct AlertCard: View {
    let alert: FinancialAlert
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                alert.type.icon
                    .foregroundColor(alert.type.color)
                    .font(.title3)
                
                VStack(alignment: .leading) {
                    Text(alert.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text(alert.date, style: .relative)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                }
                
                Spacer()
                
                if !alert.isRead {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 8, height: 8)
                }
            }
            
            if isExpanded {
                Text(alert.message)
                    .font(.body)
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.top, 5)
            }
        }
        .padding()
        .background(Color.black.opacity(0.7))
        .cornerRadius(12)
        .onTapGesture {
            withAnimation {
                isExpanded.toggle()
            }
        }
    }
}

struct FinancialAlert: Identifiable {
    let id = UUID()
    let type: AlertType
    let title: String
    let message: String
    let date: Date
    var isRead: Bool
    
    enum AlertType {
        case budgetExceeded
        case unusualSpending
        case savingsGoal
        case billReminder
        case lowBalance
        
        var icon: Image {
            switch self {
            case .budgetExceeded: return Image(systemName: "exclamationmark.triangle")
            case .unusualSpending: return Image(systemName: "chart.line.uptrend.xyaxis")
            case .savingsGoal: return Image(systemName: "flag.fill")
            case .billReminder: return Image(systemName: "doc.text.fill")
            case .lowBalance: return Image(systemName: "banknote")
            }
        }
        
        var color: Color {
            switch self {
            case .budgetExceeded: return .red
            case .unusualSpending: return .orange
            case .savingsGoal: return .green
            case .billReminder: return .blue
            case .lowBalance: return .yellow
            }
        }
    }
}

struct SmartAlertsView_Previews: PreviewProvider {
    static var previews: some View {
        SmartAlertsView()
    }
}
