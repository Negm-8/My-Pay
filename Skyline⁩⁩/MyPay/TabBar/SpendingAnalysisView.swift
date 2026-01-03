






import SwiftUI
import Charts

struct SpendingAnalysisView: View {
    @State private var spendingData: [SpendingCategory] = []
    @State private var selectedTimeFrame: TimeFrame = .monthly
    @State private var totalSpent: Double = 0
    @State private var budgetLimit: Double = 5000
    
    enum TimeFrame: String, CaseIterable {
        case weekly = "أسبوعي"
        case monthly = "شهري"
        case yearly = "سنوي"
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // بطاقة الإجمالي
                    totalSpendingCard
                    
                    // الرسم البياني
                    spendingChart
                    
                    // تصنيفات الإنفاق
                    spendingCategories
                    
                    // النصائح الذكية
                    smartRecommendations
                }
                .padding()
            }
            .background(
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
            )
            .navigationTitle("تحليل الإنفاق")
            .onAppear {
                loadSpendingData()
            }
        }
    }
    
    // بطاقة الإجمالي
    private var totalSpendingCard: some View {
        VStack(spacing: 15) {
            HStack {
                VStack(alignment: .leading) {
                    Text("إجمالي الإنفاق")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text("\(Int(totalSpent)) جنيه")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text("الميزانية")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text("\(Int(budgetLimit)) جنيه")
                        .font(.title2)
                        .foregroundColor(totalSpent > budgetLimit ? .red : .green)
                }
            }
            
            // شريط التقدم
            ProgressView(value: min(totalSpent, budgetLimit), total: budgetLimit)
                .progressViewStyle(LinearProgressViewStyle(tint: totalSpent > budgetLimit ? .red : .blue))
            
            if totalSpent > budgetLimit {
                Text("تجاوزت الميزانية بمقدار \(Int(totalSpent - budgetLimit)) جنيه")
                    .foregroundColor(.red)
                    .font(.caption)
            }
        }
        .padding()
        .background(Color.black.opacity(0.7))
        .cornerRadius(15)
    }
    
    // الرسم البياني
    private var spendingChart: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("توزيع الإنفاق")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Picker("الفترة", selection: $selectedTimeFrame) {
                    ForEach(TimeFrame.allCases, id: \.self) { frame in
                        Text(frame.rawValue).tag(frame)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .frame(width: 200)
            }
            
            Chart(spendingData) { category in
                SectorMark(
                    angle: .value("المبلغ", category.amount),
                    innerRadius: .ratio(0.6),
                    angularInset: 1.5
                )
                .cornerRadius(5)
                .foregroundStyle(by: .value("الفئة", category.name))
                .annotation(position: .overlay) {
                    Text("\(Int(category.amount))")
                        .font(.caption2)
                        .foregroundColor(.white)
                }
            }
            .frame(height: 250)
            .padding()
            .background(Color.black.opacity(0.7))
            .cornerRadius(15)
        }
    }
    
    // تصنيفات الإنفاق
    private var spendingCategories: some View {
        VStack(alignment: .leading) {
            Text("التصنيفات")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.bottom, 10)
            
            LazyVStack(spacing: 10) {
                ForEach(spendingData) { category in
                    HStack {
                        Circle()
                            .fill(category.color)
                            .frame(width: 12, height: 12)
                        
                        Text(category.name)
                            .foregroundColor(.white)
                            .font(.body)
                        
                        Spacer()
                        
                        Text("\(Int(category.amount)) جنيه")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.subheadline)
                        
                        Text("\(Int(category.percentage))%")
                            .foregroundColor(.orange)
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                    .padding()
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(10)
                }
            }
        }
    }
    
    // النصائح الذكية
    private var smartRecommendations: some View {
        VStack(alignment: .leading) {
            Text("نصائح ذكية")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.bottom, 10)
            
            let recommendations = generateRecommendations()
            
            LazyVStack(spacing: 12) {
                ForEach(recommendations, id: \.self) { recommendation in
                    HStack(alignment: .top) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(.orange)
                            .font(.caption)
                        
                        Text(recommendation)
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.orange.opacity(0.2))
                    .cornerRadius(10)
                }
            }
        }
    }
    
    // توليد النصائح الذكية
    private func generateRecommendations() -> [String] {
        var recommendations: [String] = []
        
        if totalSpent > budgetLimit {
            recommendations.append("تجاوزت ميزانيتك! حاول تقليل الإنفاق في الفترة القادمة.")
        }
        
        if let highestCategory = spendingData.max(by: { $0.amount < $1.amount }) {
            recommendations.append("أعلى إنفاقك في \(highestCategory.name). فكر في تقليله.")
        }
        
        if spendingData.contains(where: { $0.percentage > 50 }) {
            recommendations.append("إنفاقك مركّز في فئة واحدة. حاول تنويع إنفاقك.")
        }
        
        if totalSpent < budgetLimit * 0.7 {
            recommendations.append("أحسنت! أنت ضمن الميزانية. يمكنك ادخار الفائض.")
        }
        
        return recommendations
    }
    
    // تحميل بيانات الإنفاق
    private func loadSpendingData() {
        // بيانات تجريبية - في التطبيق الحقيقي بتكون من قاعدة البيانات
        spendingData = [
            SpendingCategory(name: "طعام", amount: 1500, color: .blue),
            SpendingCategory(name: "مواصلات", amount: 800, color: .green),
            SpendingCategory(name: "تسوق", amount: 1200, color: .orange),
            SpendingCategory(name: "ترفيه", amount: 600, color: .purple),
            SpendingCategory(name: "فواتير", amount: 900, color: .red)
        ]
        
        totalSpent = spendingData.reduce(0) { $0 + $1.amount }
        
        // حساب النسب المئوية
        for i in 0..<spendingData.count {
            spendingData[i].percentage = (spendingData[i].amount / totalSpent) * 100
        }
    }
}

struct SpendingCategory: Identifiable {
    let id = UUID()
    let name: String
    let amount: Double
    let color: Color
    var percentage: Double = 0
}

struct SpendingAnalysisView_Previews: PreviewProvider {
    static var previews: some View {
        SpendingAnalysisView()
    }
}
