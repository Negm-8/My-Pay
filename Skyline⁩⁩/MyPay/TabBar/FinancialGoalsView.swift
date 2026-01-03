//
//  FinancialGoalsView.swift
//  MyPay
//
//  Created by abdallah negm on 07/11/2025.
//



//import SwiftUI
//
//struct FinancialGoalsView: View {
//    @State private var goals: [FinancialGoal] = []
//    @State private var showingAddGoal = false
//    @State private var newGoalTitle = ""
//    @State private var newGoalTarget = ""
//    @State private var newGoalDeadline = Date()
//    
//    var body: some View {
//        NavigationView {
//            ZStack {
//                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                    .edgesIgnoringSafeArea(.all)
//                
//                if goals.isEmpty {
//                    emptyGoalsView
//                } else {
//                    goalsListView
//                }
//            }
//            .navigationTitle("الأهداف المالية")
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button(action: {
//                        showingAddGoal = true
//                    }) {
//                        Image(systemName: "plus")
//                            .foregroundColor(.orange)
//                    }
//                }
//            }
//            .sheet(isPresented: $showingAddGoal) {
//                addGoalView
//            }
//            .onAppear {
//                loadGoals()
//            }
//        }
//    }
//    
//    private var emptyGoalsView: some View {
//        VStack(spacing: 20) {
//            Image(systemName: "flag.fill")
//                .font(.system(size: 60))
//                .foregroundColor(.gray)
//            
//            Text("لا توجد أهداف حالياً")
//                .font(.title2)
//                .foregroundColor(.white)
//            
//            Text("اضف هدفك المالي الأول لتبدأ رحلتك")
//                .font(.body)
//                .foregroundColor(.white.opacity(0.7))
//            
//            Button("إضافة هدف جديد") {
//                showingAddGoal = true
//            }
//            .padding()
//            .background(Color.orange)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//        }
//    }
//    
//    private var goalsListView: some View {
//        ScrollView {
//            LazyVStack(spacing: 16) {
//                ForEach(goals) { goal in
//                    GoalCard(goal: goal)
//                }
//            }
//            .padding()
//        }
//    }
//    
//    private var addGoalView: some View {
//        NavigationView {
//            ZStack {
//                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                    .edgesIgnoringSafeArea(.all)
//                
//                Form {
//                    Section(header: Text("الهدف الجديد").foregroundColor(.white)) {
//                        TextField("عنوان الهدف", text: $newGoalTitle)
//                            .foregroundColor(.white)
//                        
//                        TextField("المبلغ المستهدف", text: $newGoalTarget)
//                            .keyboardType(.decimalPad)
//                            .foregroundColor(.white)
//                        
//                        DatePicker("الموعد النهائي", selection: $newGoalDeadline, in: Date()..., displayedComponents: .date)
//                            .foregroundColor(.white)
//                    }
//                    .listRowBackground(Color.black.opacity(0.7))
//                }
//                .scrollContentBackground(.hidden)
//            }
//            .navigationTitle("إضافة هدف جديد")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button("إلغاء") {
//                        showingAddGoal = false
//                    }
//                    .foregroundColor(.red)
//                }
//                
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button("حفظ") {
//                        saveNewGoal()
//                    }
//                    .foregroundColor(.orange)
//                    .disabled(newGoalTitle.isEmpty || newGoalTarget.isEmpty)
//                }
//            }
//        }
//    }
//    
//    private func loadGoals() {
//        // بيانات تجريبية
//        goals = [
//            FinancialGoal(
//                title: "شراء لابتوب جديد",
//                targetAmount: 15000,
//                currentAmount: 8000,
//                deadline: Date().addingTimeInterval(60*60*24*90), // 90 يوم
//                category: "تكنولوجيا"
//            ),
//            FinancialGoal(
//                title: "رحلة سياحية",
//                targetAmount: 8000,
//                currentAmount: 3000,
//                deadline: Date().addingTimeInterval(60*60*24*180), // 180 يوم
//                category: "ترفيه"
//            ),
//            FinancialGoal(
//                title: "ادخار طارئ",
//                targetAmount: 20000,
//                currentAmount: 12000,
//                deadline: Date().addingTimeInterval(60*60*24*365), // سنة
//                category: "طوارئ"
//            )
//        ]
//    }
//    
//    private func saveNewGoal() {
//        guard let targetAmount = Double(newGoalTarget) else { return }
//        
//        let newGoal = FinancialGoal(
//            title: newGoalTitle,
//            targetAmount: targetAmount,
//            currentAmount: 0,
//            deadline: newGoalDeadline,
//            category: "عام"
//        )
//        
//        goals.append(newGoal)
//        
//        // إعادة تعيين الحقول
//        newGoalTitle = ""
//        newGoalTarget = ""
//        newGoalDeadline = Date()
//        
//        showingAddGoal = false
//    }
//}
//
//struct GoalCard: View {
//    let goal: FinancialGoal
//    @State private var progress: Double = 0
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 12) {
//            HStack {
//                VStack(alignment: .leading) {
//                    Text(goal.title)
//                        .font(.headline)
//                        .foregroundColor(.white)
//                    
//                    Text(goal.category)
//                        .font(.caption)
//                        .foregroundColor(.orange)
//                }
//                
//                Spacer()
//                
//                VStack(alignment: .trailing) {
//                    Text("\(Int(goal.currentAmount))/\(Int(goal.targetAmount))")
//                        .font(.subheadline)
//                        .foregroundColor(.white)
//                    
//                    Text("\(Int(progress * 100))%")
//                        .font(.caption)
//                        .fontWeight(.bold)
//                        .foregroundColor(.green)
//                }
//            }
//            
//            // شريط التقدم
//            ProgressView(value: progress)
//                .progressViewStyle(LinearProgressViewStyle(tint: progressColor))
//            
//            HStack {
//                Text("متبقي: \(Int(goal.targetAmount - goal.currentAmount)) جنيه")
//                    .font(.caption)
//                    .foregroundColor(.white.opacity(0.7))
//                
//                Spacer()
//                
//                Text("ينتهي في \(goal.deadline, style: .date)")
//                    .font(.caption)
//                    .foregroundColor(daysRemaining <= 7 ? .red : .white.opacity(0.7))
//            }
//            
//            if daysRemaining <= 30 {
//                HStack {
//                    Image(systemName: "clock.fill")
//                        .foregroundColor(.orange)
//                        .font(.caption)
//                    
//                    Text("\(daysRemaining) يوم متبقي")
//                        .font(.caption)
//                        .foregroundColor(.orange)
//                }
//            }
//        }
//        .padding()
//        .background(Color.black.opacity(0.7))
//        .cornerRadius(12)
//        .onAppear {
//            progress = goal.currentAmount / goal.targetAmount
//        }
//    }
//    
//    private var progressColor: Color {
//        switch progress {
//        case 0..<0.3: return .red
//        case 0.3..<0.7: return .orange
//        case 0.7..<1: return .yellow
//        default: return .green
//        }
//    }
//    
//    private var daysRemaining: Int {
//        let calendar = Calendar.current
//        let components = calendar.dateComponents([.day], from: Date(), to: goal.deadline)
//        return components.day ?? 0
//    }
//}
//
//struct FinancialGoal: Identifiable {
//    let id = UUID()
//    let title: String
//    let targetAmount: Double
//    var currentAmount: Double
//    let deadline: Date
//    let category: String
//}
//
//struct FinancialGoalsView_Previews: PreviewProvider {
//    static var previews: some View {
//        FinancialGoalsView()
//    }
//}






















import SwiftUI

struct FinancialGoalsView: View {
    @State private var goals: [FinancialGoal] = []
    @State private var showingAddGoal = false
    @State private var newGoalTitle = ""
    @State private var newGoalTarget = ""
    @State private var newGoalDeadline = Date()
    @State private var showingAddMoney = false
    @State private var selectedGoal: FinancialGoal?
    @State private var addAmount = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                if goals.isEmpty {
                    emptyGoalsView
                } else {
                    goalsListView
                }
            }
            .navigationTitle("الأهداف المالية")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddGoal = true
                    }) {
                        Image(systemName: "plus")
                            .foregroundColor(.orange)
                    }
                }
            }
            .sheet(isPresented: $showingAddGoal) {
                addGoalView
            }
            .sheet(isPresented: $showingAddMoney) {
                if let goal = selectedGoal {
                    addMoneyToGoalView(goal: goal)
                }
            }
            .onAppear {
                loadGoals()
            }
        }
    }
    
    private var emptyGoalsView: some View {
        VStack(spacing: 20) {
            Image(systemName: "flag.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("لا توجد أهداف حالياً")
                .font(.title2)
                .foregroundColor(.white)
            
            Text("اضف هدفك المالي الأول لتبدأ رحلتك")
                .font(.body)
                .foregroundColor(.white.opacity(0.7))
            
            Button("إضافة هدف جديد") {
                showingAddGoal = true
            }
            .padding()
            .background(Color.orange)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
    
    private var goalsListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(goals) { goal in
                    GoalCard(goal: goal, onAddMoney: {
                        selectedGoal = goal
                        showingAddMoney = true
                    })
                }
            }
            .padding()
        }
    }
    
    private var addGoalView: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                Form {
                    Section(header: Text("الهدف الجديد").foregroundColor(.white)) {
                        TextField("عنوان الهدف", text: $newGoalTitle)
                            .foregroundColor(.white)
                        
                        TextField("المبلغ المستهدف", text: $newGoalTarget)
                            .keyboardType(.decimalPad)
                            .foregroundColor(.white)
                        
                        DatePicker("الموعد النهائي", selection: $newGoalDeadline, in: Date()..., displayedComponents: .date)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(Color.black.opacity(0.7))
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("إضافة هدف جديد")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("إلغاء") {
                        showingAddGoal = false
                    }
                    .foregroundColor(.red)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("حفظ") {
                        saveNewGoal()
                    }
                    .foregroundColor(.orange)
                    .disabled(newGoalTitle.isEmpty || newGoalTarget.isEmpty)
                }
            }
        }
    }
    
    private func addMoneyToGoalView(goal: FinancialGoal) -> some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Text("إضافة مدخرات لـ \(goal.title)")
                        .font(.title2)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    VStack(spacing: 10) {
                        Text("المبلغ الحالي: \(Int(goal.currentAmount)) جنيه")
                            .foregroundColor(.white)
                        
                        Text("المستهدف: \(Int(goal.targetAmount)) جنيه")
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text("المتبقي: \(Int(goal.targetAmount - goal.currentAmount)) جنيه")
                            .foregroundColor(.orange)
                    }
                    
                    TextField("المبلغ المضاف", text: $addAmount)
                        .keyboardType(.decimalPad)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    
                    // أزرار سريعة
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10) {
                        ForEach([100, 200, 500, 1000, 2000, 5000], id: \.self) { amount in
                            Button("\(amount)") {
                                addAmount = "\(amount)"
                            }
                            .padding(8)
                            .background(Color.orange.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                    
                    Button("إضافة المبلغ") {
                        if let amount = Double(addAmount) {
                            addMoneyToGoal(goalId: goal.id, amount: amount)
                            showingAddMoney = false
                            addAmount = ""
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .disabled(addAmount.isEmpty)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("إضافة مدخرات")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("إلغاء") {
                        showingAddMoney = false
                        addAmount = ""
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }
    
    private func loadGoals() {
        // بيانات تجريبية - في التطبيق الحقيقي بتكون من قاعدة البيانات
        goals = [
            FinancialGoal(
                title: "شراء لابتوب جديد",
                targetAmount: 15000,
                currentAmount: 8000,
                deadline: Date().addingTimeInterval(60*60*24*90), // 90 يوم
                category: "تكنولوجيا"
            ),
            FinancialGoal(
                title: "رحلة سياحية",
                targetAmount: 8000,
                currentAmount: 3000,
                deadline: Date().addingTimeInterval(60*60*24*180), // 180 يوم
                category: "ترفيه"
            ),
            FinancialGoal(
                title: "ادخار طارئ",
                targetAmount: 20000,
                currentAmount: 12000,
                deadline: Date().addingTimeInterval(60*60*24*365), // سنة
                category: "طوارئ"
            )
        ]
    }
    
    private func saveNewGoal() {
        guard let targetAmount = Double(newGoalTarget) else { return }
        
        let newGoal = FinancialGoal(
            title: newGoalTitle,
            targetAmount: targetAmount,
            currentAmount: 0,
            deadline: newGoalDeadline,
            category: "عام"
        )
        
        goals.append(newGoal)
        
        // إعادة تعيين الحقول
        newGoalTitle = ""
        newGoalTarget = ""
        newGoalDeadline = Date()
        
        showingAddGoal = false
    }
    
    private func addMoneyToGoal(goalId: UUID, amount: Double) {
        if let index = goals.firstIndex(where: { $0.id == goalId }) {
            goals[index].currentAmount += amount
            
            // لا تسمح بتجاوز المبلغ المستهدف
            if goals[index].currentAmount > goals[index].targetAmount {
                goals[index].currentAmount = goals[index].targetAmount
            }
            
            // حفظ التغييرات (في التطبيق الحقيقي بتكون في قاعدة البيانات)
            saveGoalsToStorage()
        }
    }
    
    private func saveGoalsToStorage() {
        // هنا بتكون عملية الحفظ في UserDefaults أو Core Data
        print("تم حفظ الأهداف: \(goals)")
    }
}

struct GoalCard: View {
    let goal: FinancialGoal
    var onAddMoney: () -> Void
    @State private var progress: Double = 0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text(goal.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text(goal.category)
                        .font(.caption)
                        .foregroundColor(.orange)
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text("\(Int(goal.currentAmount))/\(Int(goal.targetAmount))")
                        .font(.subheadline)
                        .foregroundColor(.white)
                    
                    Text("\(Int(progress * 100))%")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(progressColor)
                }
            }
            
            // شريط التقدم
            ProgressView(value: progress)
                .progressViewStyle(LinearProgressViewStyle(tint: progressColor))
            
            HStack {
                Text("متبقي: \(Int(goal.targetAmount - goal.currentAmount)) جنيه")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                if progress < 1.0 {
                    Button(action: onAddMoney) {
                        Text("إضافة مدخرات")
                            .font(.caption)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                } else {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title3)
                }
            }
            
            if daysRemaining <= 30 && progress < 1.0 {
                HStack {
                    Image(systemName: "clock.fill")
                        .foregroundColor(.orange)
                        .font(.caption)
                    
                    Text("\(daysRemaining) يوم متبقي")
                        .font(.caption)
                        .foregroundColor(.orange)
                    
                    Spacer()
                    
                    Text("مطلوب: \(Int(dailySavingRequired)) جنيه/يوم")
                        .font(.caption2)
                        .foregroundColor(.red)
                }
            }
            
            if progress >= 1.0 {
                HStack {
                    Image(systemName: "trophy.fill")
                        .foregroundColor(.yellow)
                    
                    Text("تم تحقيق الهدف! 🎉")
                        .font(.caption)
                        .foregroundColor(.yellow)
                }
                .padding(.top, 5)
            }
        }
        .padding()
        .background(Color.black.opacity(0.7))
        .cornerRadius(12)
        .onAppear {
            progress = goal.currentAmount / goal.targetAmount
        }
    }
    
    private var progressColor: Color {
        switch progress {
        case 0..<0.3: return .red
        case 0.3..<0.7: return .orange
        case 0.7..<1: return .yellow
        default: return .green
        }
    }
    
    private var daysRemaining: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: Date(), to: goal.deadline)
        return max(components.day ?? 0, 0)
    }
    
    private var dailySavingRequired: Double {
        guard daysRemaining > 0 else { return 0 }
        let remainingAmount = goal.targetAmount - goal.currentAmount
        return remainingAmount / Double(daysRemaining)
    }
}

struct FinancialGoal: Identifiable {
    let id = UUID()
    let title: String
    let targetAmount: Double
    var currentAmount: Double
    let deadline: Date
    let category: String
}

struct FinancialGoalsView_Previews: PreviewProvider {
    static var previews: some View {
        FinancialGoalsView()
    }
}
