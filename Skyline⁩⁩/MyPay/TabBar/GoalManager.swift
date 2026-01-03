//
//  GoalManager.swift
//  MyPay
//
//  Created by abdallah negm on 07/11/2025.
//

import SwiftUI

class GoalManager: ObservableObject {
    @Published var goals: [FinancialGoal] = []
    
    init() {
        loadGoals()
        setupNotifications()
    }
    
    private func setupNotifications() {
        NotificationCenter.default.addObserver(
            forName: NSNotification.Name("AddToGoalSavings"),
            object: nil,
            queue: .main
        ) { [weak self] notification in
            if let amount = notification.userInfo?["amount"] as? Double,
               let category = notification.userInfo?["category"] as? String {
                self?.distributeSavings(amount: amount, category: category)
            }
        }
    }
    
    private func distributeSavings(amount: Double, category: String) {
        // توزيع المدخرات على الأهداف المناسبة
        let relevantGoals = goals.filter { goal in
            goal.category == category || goal.category == "عام"
        }
        
        if !relevantGoals.isEmpty {
            let amountPerGoal = amount / Double(relevantGoals.count)
            
            for goal in relevantGoals {
                if let index = goals.firstIndex(where: { $0.id == goal.id }) {
                    goals[index].currentAmount += amountPerGoal
                    
                    // لا تسمح بتجاوز المبلغ المستهدف
                    if goals[index].currentAmount > goals[index].targetAmount {
                        goals[index].currentAmount = goals[index].targetAmount
                    }
                }
            }
            
            saveGoals()
        }
    }
    
    private func loadGoals() {
        // تحميل الأهداف من التخزين
    }
    
    private func saveGoals() {
        // حفظ الأهداف في التخزين
    }
}
