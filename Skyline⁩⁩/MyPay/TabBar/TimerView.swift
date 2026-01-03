








//import SwiftUI
//import PhotosUI
//import Vision
//import AVFoundation
//
//struct SalaryView: View {
//    @State private var totalSalary: Double = 0
//    @State private var remainingSalary: Double = 0
//    @State private var salaryInput: String = ""
//    @State private var deductionInput: String = ""
//    @State private var showSalaryInput = false
//    @State private var showDeductionInput = false
//    @State private var scannedAmount: Double = 0
//    @State private var scannedImage: UIImage?
//    @State private var showScannedResult = false
//    @State private var scannedText: String = ""
//    @State private var isLoading = false
//    @State private var errorMessage: String?
//    @State private var showImagePicker = false
//    @State private var expenseHistory: [Expense] = []
//    @State private var budgetLimit: Double = 5000
//    @State private var showBudgetAlert = false
//    @State private var autoCategorizedCategory: String = ""
//    
//    var body: some View {
//        NavigationView {
//            VStack {
//                Spacer()
//                
//                // الدائرة المتحركة
//                ZStack {
//                    Circle()
//                        .stroke(lineWidth: 20)
//                        .opacity(0.3)
//                        .foregroundColor(.gray)
//
//                    Circle()
//                        .trim(from: 0.0, to: progress)
//                        .stroke(
//                            AngularGradient(
//                                gradient: Gradient(colors: [progressColor, progressColor.opacity(0.7)]),
//                                center: .center
//                            ),
//                            style: StrokeStyle(lineWidth: 20, lineCap: .round)
//                        )
//                        .rotationEffect(.degrees(-90))
//                        .animation(.easeInOut, value: progress)
//
//                    VStack {
//                        Text("المتبقي")
//                            .foregroundColor(.white.opacity(0.7))
//                            .font(.caption)
//                        Text("\(Int(remainingSalary)) EGP")
//                            .font(.system(size: 40, weight: .bold, design: .rounded))
//                            .foregroundColor(.white)
//
//                        Text("\(Int(progress * 100))%")
//                            .font(.headline)
//                            .foregroundColor(.white.opacity(0.8))
//                        
//                        if remainingSalary < totalSalary * 0.2 {
//                            Text("إنفاق مرتفع!")
//                                .font(.caption)
//                                .foregroundColor(.red)
//                                .padding(.top, 5)
//                        }
//                    }
//                }
//                .frame(width: 250, height: 250)
//                .padding(.bottom, 20)
//
//                // ملخص سريع
//                HStack(spacing: 15) {
//                    VStack {
//                        Text("الإجمالي")
//                            .font(.caption)
//                            .foregroundColor(.white.opacity(0.7))
//                        Text("\(Int(totalSalary))")
//                            .font(.title3)
//                            .fontWeight(.semibold)
//                            .foregroundColor(.white)
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.blue.opacity(0.3))
//                    .cornerRadius(10)
//                    
//                    VStack {
//                        Text("المصروفات")
//                            .font(.caption)
//                            .foregroundColor(.white.opacity(0.7))
//                        Text("\(Int(totalSalary - remainingSalary))")
//                            .font(.title3)
//                            .fontWeight(.semibold)
//                            .foregroundColor(.red)
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.red.opacity(0.3))
//                    .cornerRadius(10)
//                }
//                .padding(.horizontal)
//                .padding(.bottom, 10)
//
//                Spacer()
//
//                // صف الأزرار العلوي
//                HStack(spacing: 15) {
//                    // زر الإضافة
//                    Button(action: {
//                        showSalaryInput = true
//                    }) {
//                        HStack {
//                            Image(systemName: "plus")
//                                .font(.system(size: 20, weight: .bold))
//                            Text("إضافة")
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                    .sheet(isPresented: $showSalaryInput) {
//                        salaryInputView
//                    }
//                    
//                    // زر مسح الفاتورة
//                    Button(action: {
//                        showImagePicker = true
//                    }) {
//                        HStack {
//                            if isLoading {
//                                ProgressView()
//                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
//                                    .scaleEffect(0.8)
//                            } else {
//                                Image(systemName: "camera.fill")
//                                    .font(.system(size: 20, weight: .bold))
//                            }
//                            Text("مسح فاتورة")
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(remainingSalary <= 0 ? Color.gray : Color.purple)
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                    .disabled(remainingSalary <= 0 || isLoading)
//                    .sheet(isPresented: $showImagePicker) {
//                        ImagePickerWithCamera(selectedImage: $scannedImage, onImagePicked: { image in
//                            processScannedImage(image)
//                        })
//                    }
//                }
//                .padding(.horizontal)
//                
//                // صف الأزرار السفلي
//                HStack(spacing: 15) {
//                    // زر الخصم اليدوي
//                    Button(action: {
//                        showDeductionInput = true
//                    }) {
//                        HStack {
//                            Image(systemName: "minus")
//                                .font(.system(size: 20, weight: .bold))
//                            Text("خصم")
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(remainingSalary <= 0 ? Color.gray : Color.red)
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                    .disabled(remainingSalary <= 0)
//                    .sheet(isPresented: $showDeductionInput) {
//                        deductionInputView
//                    }
//                    
//                    // زر الإعادة
//                    Button(action: {
//                        resetSalary()
//                    }) {
//                        HStack {
//                            Image(systemName: "arrow.clockwise")
//                                .font(.system(size: 20, weight: .bold))
//                            Text("إعادة")
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.gray)
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                }
//                .padding(.horizontal)
//                .padding(.top, 10)
//                
//                // زر عرض السجل
//                if !expenseHistory.isEmpty {
//                    NavigationLink(destination: ExpenseHistoryView(expenses: expenseHistory)) {
//                        HStack {
//                            Image(systemName: "list.bullet")
//                                .font(.system(size: 18, weight: .bold))
//                            Text("سجل المصروفات")
//                            Spacer()
//                            Text("\(expenseHistory.count)")
//                                .font(.caption)
//                                .padding(6)
//                                .background(Color.orange)
//                                .foregroundColor(.white)
//                                .clipShape(Circle())
//                        }
//                        .padding()
//                        .background(Color.black.opacity(0.7))
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                    .padding(.horizontal)
//                    .padding(.top, 10)
//                }
//                
//                if let error = errorMessage {
//                    Text(error)
//                        .foregroundColor(.red)
//                        .padding()
//                }
//                
//                Spacer()
//            }
//            .sheet(isPresented: $showScannedResult) {
//                ScannedResultView(
//                    scannedAmount: $scannedAmount,
//                    scannedImage: $scannedImage,
//                    scannedText: $scannedText,
//                    showResult: $showScannedResult,
//                    autoCategory: autoCategorizedCategory,
//                    onConfirm: { amount, category in
//                        deduct(amount: amount, category: category, description: "فاتورة ممسوحة")
//                    }
//                )
//            }
//            .alert("تجاوز الميزانية!", isPresented: $showBudgetAlert) {
//                Button("حسناً", role: .cancel) { }
//            } message: {
//                Text("لقد تجاوزت ميزانيتك الشهرية! الإنفاق الحالي: \(Int(totalSalary - remainingSalary)) جنيه")
//            }
//            .navigationTitle("مرتبي")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button(action: {
//                        // إعدادات إضافية
//                    }) {
//                        Image(systemName: "gear")
//                            .foregroundColor(.orange)
//                    }
//                }
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                .edgesIgnoringSafeArea(.all)
//        )
//    }
//    
//    // واجهة إدخال الراتب
//    private var salaryInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال الراتب")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $salaryInput)
//                .keyboardType(.decimalPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("حفظ") {
//                if let amount = Double(salaryInput) {
//                    totalSalary = amount
//                    remainingSalary = amount
//                    salaryInput = ""
//                    showSalaryInput = false
//                    
//                    // إعادة تعيين السجل
//                    expenseHistory.removeAll()
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium])
//    }
//    
//    // واجهة إدخال الخصم
//    private var deductionInputView: some View {
//        VStack(spacing: 20) {
//            Text("إدخال مبلغ الخصم")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            TextField("المبلغ بالجنيه", text: $deductionInput)
//                .keyboardType(.decimalPad)
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            TextField("الوصف (اختياري)", text: .constant(""))
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(10)
//                .padding(.horizontal)
//            
//            Button("خصم") {
//                if let amount = Double(deductionInput) {
//                    deduct(amount: amount, category: "مصروفات يدوية", description: "خصم يدوي")
//                    deductionInput = ""
//                    showDeductionInput = false
//                }
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            .background(Color.red)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium])
//    }
//
//    // نسبة الراتب المتبقي
//    var progress: CGFloat {
//        guard totalSalary > 0 else { return 0 }
//        return CGFloat(remainingSalary / totalSalary)
//    }
//    
//    // لون الدائرة حسب النسبة
//    var progressColor: Color {
//        switch progress {
//        case 0.7...1.0: return .green
//        case 0.4..<0.7: return .orange
//        default: return .red
//        }
//    }
//
//    // خصم جزء من الراتب مع التصنيف
//    func deduct(amount: Double, category: String, description: String) {
//        withAnimation {
//            remainingSalary = max(remainingSalary - amount, 0)
//            
//            // إضافة للسجل
//            let newExpense = Expense(
//                amount: amount,
//                category: category,
//                description: description,
//                date: Date(),
//                image: scannedImage
//            )
//            expenseHistory.insert(newExpense, at: 0)
//            
//            // التحقق من الميزانية
//            checkBudgetAlert()
//        }
//    }
//    
//    // إعادة تعيين الراتب
//    func resetSalary() {
//        withAnimation {
//            totalSalary = 0
//            remainingSalary = 0
//            errorMessage = nil
//            expenseHistory.removeAll()
//            showBudgetAlert = false
//        }
//    }
//    
//    // التحقق من تجاوز الميزانية
//    private func checkBudgetAlert() {
//        let totalSpent = totalSalary - remainingSalary
//        if totalSpent > budgetLimit && !showBudgetAlert {
//            showBudgetAlert = true
//        }
//    }
//    
//    // نظام التصنيف التلقائي
//    private func autoCategorizeExpense(_ amount: Double, description: String) -> String {
//        let lowercasedDescription = description.lowercased()
//        
//        // فئات الإنفاق مع الكلمات المفتاحية
//        let categories: [(name: String, keywords: [String])] = [
//            ("طعام", ["مطعم", "وجبة", "اكل", "مأكولات", "سوبرماركت", "سوق", "غذاء", "طعام", "مشروبات"]),
//            ("مواصلات", ["بنزين", "وقود", "تكسي", "أوتوبيس", "مترو", "مواصلات", "سيارة", "تاكسي", "مواصلات"]),
//            ("تسوق", ["ملابس", "أحذية", "هاردوير", "سوفتوير", "تسوق", "ماركت", "شراء", "ماركت", "ملابس"]),
//            ("ترفيه", ["سينما", "ملهى", "حديقة", "تلفزيون", "نت", "ألعاب", "ترفيه", "نادي", "رياضة"]),
//            ("فواتير", ["كهرباء", "ماء", "غاز", "تليفون", "انترنت", "فورة", "كهرباء", "مياه"]),
//            ("صحة", ["صيدلية", "دكتور", "مستشفى", "تحليل", "علاج", "أدوية", "صحة", "مستشفى"]),
//            ("تعليم", ["كتاب", "كورس", "دراسة", "مدرسة", "جامعة", "تعليم", "دراسة", "كتب"])
//        ]
//        
//        for category in categories {
//            for keyword in category.keywords {
//                if lowercasedDescription.contains(keyword) {
//                    return category.name
//                }
//            }
//        }
//        
//        // إذا لم يتم التعرف، نستخدم التصنيف حسب المبلغ
//        return categorizeByAmount(amount)
//    }
//    
//    private func categorizeByAmount(_ amount: Double) -> String {
//        switch amount {
//        case 0...100: return "مصروفات بسيطة"
//        case 101...500: return "مشتريات متوسطة"
//        case 501...1000: return "مشتريات كبيرة"
//        default: return "مشتريات رئيسية"
//        }
//    }
//    
//    // معالجة الصورة الممسوحة باستخدام الذكاء الاصطناعي
//    private func processScannedImage(_ image: UIImage) {
//        isLoading = true
//        errorMessage = nil
//        
//        // استخدام Vision Framework لتحليل النص
//        guard let cgImage = image.cgImage else {
//            errorMessage = "لا يمكن معالجة الصورة"
//            isLoading = false
//            return
//        }
//        
//        let request = VNRecognizeTextRequest { request, error in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                
//                if let error = error {
//                    self.errorMessage = "خطأ في التعرف على النص: \(error.localizedDescription)"
//                    return
//                }
//                
//                guard let observations = request.results as? [VNRecognizedTextObservation] else {
//                    self.errorMessage = "لم يتم العثور على نص في الصورة"
//                    return
//                }
//                
//                let extractedText = observations.compactMap { observation in
//                    observation.topCandidates(1).first?.string
//                }.joined(separator: " ")
//                
//                self.scannedText = extractedText
//                self.scannedImage = image
//                
//                // البحث عن المبلغ في النص المستخرج باستخدام الذكاء الاصطناعي المتقدم
//                if let amount = self.advancedAmountExtraction(extractedText) {
//                    self.scannedAmount = amount
//                    
//                    // التصنيف التلقائي
//                    self.autoCategorizedCategory = self.autoCategorizeExpense(amount, description: extractedText)
//                    
//                    self.showScannedResult = true
//                } else {
//                    self.errorMessage = "لم يتم العثور على مبلغ في الفاتورة"
//                    self.scannedAmount = 0
//                    self.autoCategorizedCategory = "غير مصنف"
//                    self.showScannedResult = true
//                }
//            }
//        }
//        
//        // تحسين إعدادات التعرف على النص للفواتير
//        request.recognitionLevel = .accurate
//        request.usesLanguageCorrection = true
//        request.recognitionLanguages = ["ar", "en"] // العربية والإنجليزية
//        
//        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
//        
//        DispatchQueue.global(qos: .userInitiated).async {
//            do {
//                try handler.perform([request])
//            } catch {
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    self.errorMessage = "خطأ في معالجة الصورة: \(error.localizedDescription)"
//                }
//            }
//        }
//    }
//    
//    // استخراج المبلغ باستخدام خوارزمية متقدمة
//    private func advancedAmountExtraction(_ text: String) -> Double? {
//        let patterns = [
//            // أنماط الفواتير العربية
//            "([٠-٩0-9]+[.,]?[٠-٩0-9]*)\\s*(جنيه|EGP|ج\\.?|£|L\\.?E?\\s*\\.?|ل\\.?)",
//            "إجمالي\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
//            "المجموع\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
//            "مبلغ\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
//            "المبلغ\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
//            
//            // أنماط الفواتير الإنجليزية
//            "Total\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
//            "Amount\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
//            "EGP\\s*([0-9]+[.,]?[0-9]*)",
//            "L\\.E\\s*([0-9]+[.,]?[0-9]*)",
//            "Price\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
//            
//            // البحث عن أرقام كبيرة (أكثر من 10) والتي قد تمثل المبلغ الإجمالي
//            "\\b([١-٩1-9][٠-٩0-9]{2,}|[٢-٩2-9][٠-٩0-9]{2,})\\b"
//        ]
//        
//        var foundAmounts: [Double] = []
//        
//        for pattern in patterns {
//            if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) {
//                let matches = regex.matches(in: text, range: NSRange(text.startIndex..., in: text))
//                
//                for match in matches {
//                    for rangeIndex in 1..<match.numberOfRanges {
//                        let range = match.range(at: rangeIndex)
//                        if range.location != NSNotFound,
//                           let swiftRange = Range(range, in: text) {
//                            let amountString = String(text[swiftRange])
//                            if let amount = cleanAndConvertAmount(amountString) {
//                                foundAmounts.append(amount)
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        
//        // اختيار أكبر مبلغ (عادةً المبلغ الإجمالي)
//        return foundAmounts.max()
//    }
//    
//    private func cleanAndConvertAmount(_ amountString: String) -> Double? {
//        // تنظيف الرقم وتحويله
//        let cleanString = amountString
//            .replacingOccurrences(of: "٫", with: ".") // النقاط العربية
//            .replacingOccurrences(of: "٬", with: "") // الفواصل العربية
//            .replacingOccurrences(of: ",", with: "") // الفواصل الإنجليزية
//            .replacingOccurrences(of: " ", with: "")
//            .replacingOccurrences(of: "جنية", with: "")
//            .replacingOccurrences(of: "جنيه", with: "")
//            .replacingOccurrences(of: "EGP", with: "")
//            .replacingOccurrences(of: "L.E", with: "")
//            .replacingOccurrences(of: "LE", with: "")
//            .trimmingCharacters(in: .whitespacesAndNewlines)
//        
//        // تحويل الأرقام العربية إلى إنجليزية
//        let englishNumbers = convertArabicNumbersToEnglish(cleanString)
//        
//        return Double(englishNumbers)
//    }
//    
//    private func convertArabicNumbersToEnglish(_ text: String) -> String {
//        let arabicNumbers: [Character: Character] = [
//            "٠": "0", "١": "1", "٢": "2", "٣": "3",
//            "٤": "4", "٥": "5", "٦": "6", "٧": "7",
//            "٨": "8", "٩": "9"
//        ]
//        
//        return String(text.map { arabicNumbers[$0] ?? $0 })
//    }
//}
//
//// نموذج المصروف
//struct Expense: Identifiable {
//    let id = UUID()
//    let amount: Double
//    let category: String
//    let description: String
//    let date: Date
//    let image: UIImage?
//}
//
//// شاشة سجل المصروفات
//struct ExpenseHistoryView: View {
//    let expenses: [Expense]
//    
//    var body: some View {
//        ZStack {
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                .edgesIgnoringSafeArea(.all)
//            
//            if expenses.isEmpty {
//                VStack {
//                    Image(systemName: "list.bullet.rectangle")
//                        .font(.system(size: 60))
//                        .foregroundColor(.gray)
//                    Text("لا توجد مصروفات مسجلة")
//                        .foregroundColor(.white)
//                        .font(.title2)
//                }
//            } else {
//                ScrollView {
//                    LazyVStack(spacing: 12) {
//                        ForEach(expenses) { expense in
//                            ExpenseRow(expense: expense)
//                        }
//                    }
//                    .padding()
//                }
//            }
//        }
//        .navigationTitle("سجل المصروفات")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//}
//
//struct ExpenseRow: View {
//    let expense: Expense
//    
//    var body: some View {
//        HStack(spacing: 15) {
//            if let image = expense.image {
//                Image(uiImage: image)
//                    .resizable()
//                    .scaledToFill()
//                    .frame(width: 50, height: 50)
//                    .cornerRadius(8)
//            } else {
//                Rectangle()
//                    .fill(Color.gray.opacity(0.3))
//                    .frame(width: 50, height: 50)
//                    .cornerRadius(8)
//                    .overlay(
//                        Image(systemName: "doc.text")
//                            .foregroundColor(.white)
//                    )
//            }
//            
//            VStack(alignment: .leading, spacing: 4) {
//                Text(expense.category)
//                    .font(.headline)
//                    .foregroundColor(.white)
//                
//                Text(expense.description)
//                    .font(.caption)
//                    .foregroundColor(.white.opacity(0.7))
//                
//                Text(expense.date, style: .date)
//                    .font(.caption2)
//                    .foregroundColor(.white.opacity(0.5))
//            }
//            
//            Spacer()
//            
//            Text("\(Int(expense.amount)) جنيه")
//                .font(.headline)
//                .foregroundColor(.red)
//        }
//        .padding()
//        .background(Color.black.opacity(0.7))
//        .cornerRadius(12)
//    }
//}
//
//// مكون لالتقاط الصور باستخدام الكاميرا أو المعرض
//struct ImagePickerWithCamera: UIViewControllerRepresentable {
//    @Binding var selectedImage: UIImage?
//    var onImagePicked: (UIImage) -> Void
//    @Environment(\.presentationMode) private var presentationMode
//    
//    func makeUIViewController(context: Context) -> UIImagePickerController {
//        let picker = UIImagePickerController()
//        picker.delegate = context.coordinator
//        picker.sourceType = .camera
//        picker.cameraCaptureMode = .photo
//        return picker
//    }
//    
//    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
//    
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
//        let parent: ImagePickerWithCamera
//        
//        init(_ parent: ImagePickerWithCamera) {
//            self.parent = parent
//        }
//        
//        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//            if let image = info[.originalImage] as? UIImage {
//                parent.selectedImage = image
//                parent.onImagePicked(image)
//            }
//            parent.presentationMode.wrappedValue.dismiss()
//        }
//        
//        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//            parent.presentationMode.wrappedValue.dismiss()
//        }
//    }
//}
//
//// شاشة عرض نتيجة المسح المحدثة
//struct ScannedResultView: View {
//    @Binding var scannedAmount: Double
//    @Binding var scannedImage: UIImage?
//    @Binding var scannedText: String
//    @Binding var showResult: Bool
//    var autoCategory: String
//    var onConfirm: (Double, String) -> Void
//    @State private var manualAmount: String = ""
//    @State private var selectedCategory: String = ""
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            Text("نتيجة المسح")
//                .font(.title)
//                .foregroundColor(.white)
//                .padding()
//            
//            if let image = scannedImage {
//                Image(uiImage: image)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 200)
//                    .cornerRadius(10)
//                    .padding(.horizontal)
//            }
//            
//            ScrollView {
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("النص المستخرج:")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                    
//                    Text(scannedText)
//                        .foregroundColor(.white.opacity(0.8))
//                        .multilineTextAlignment(.leading)
//                        .padding()
//                        .background(Color.white.opacity(0.1))
//                        .cornerRadius(10)
//                    
//                    if !autoCategory.isEmpty {
//                        HStack {
//                            Image(systemName: "tag.fill")
//                                .foregroundColor(.orange)
//                            Text("التصنيف التلقائي: \(autoCategory)")
//                                .foregroundColor(.orange)
//                                .font(.subheadline)
//                        }
//                        .padding(.top, 5)
//                    }
//                }
//            }
//            .frame(maxHeight: 150)
//            .padding(.horizontal)
//            
//            if scannedAmount > 0 {
//                VStack(spacing: 10) {
//                    Text("المبلغ المستخرج: \(Int(scannedAmount)) جنيه")
//                        .font(.title2)
//                        .foregroundColor(.orange)
//                    
//                    // اختيار التصنيف
//                    Picker("التصنيف", selection: $selectedCategory) {
//                        Text(autoCategory).tag(autoCategory)
//                        Text("طعام").tag("طعام")
//                        Text("مواصلات").tag("مواصلات")
//                        Text("تسوق").tag("تسوق")
//                        Text("ترفيه").tag("ترفيه")
//                        Text("فواتير").tag("فواتير")
//                        Text("صحة").tag("صحة")
//                        Text("تعليم").tag("تعليم")
//                    }
//                    .pickerStyle(MenuPickerStyle())
//                    .padding()
//                    .background(Color(.systemGray6))
//                    .cornerRadius(10)
//                    .padding(.horizontal)
//                }
//                .padding()
//            } else {
//                VStack {
//                    Text("لم يتم التعرف على المبلغ تلقائياً")
//                        .foregroundColor(.red)
//                    
//                    TextField("أدخل المبلغ يدوياً", text: $manualAmount)
//                        .keyboardType(.decimalPad)
//                        .padding()
//                        .background(Color(.systemGray6))
//                        .cornerRadius(10)
//                        .padding(.horizontal)
//                    
//                    Picker("التصنيف", selection: $selectedCategory) {
//                        Text("اختر التصنيف").tag("")
//                        Text("طعام").tag("طعام")
//                        Text("مواصلات").tag("مواصلات")
//                        Text("تسوق").tag("تسوق")
//                        Text("ترفيه").tag("ترفيه")
//                        Text("فواتير").tag("فواتير")
//                        Text("صحة").tag("صحة")
//                        Text("تعليم").tag("تعليم")
//                    }
//                    .pickerStyle(MenuPickerStyle())
//                    .padding()
//                    .background(Color(.systemGray6))
//                    .cornerRadius(10)
//                    .padding(.horizontal)
//                }
//            }
//            
//            HStack(spacing: 20) {
//                Button("إلغاء") {
//                    showResult = false
//                }
//                .padding()
//                .frame(maxWidth: .infinity)
//                .background(Color.gray)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//                
//                Button("تأكيد الخصم") {
//                    let amountToDeduct: Double
//                    let categoryToUse: String
//                    
//                    if scannedAmount > 0 {
//                        amountToDeduct = scannedAmount
//                    } else if let manualAmountValue = Double(manualAmount) {
//                        amountToDeduct = manualAmountValue
//                    } else {
//                        return
//                    }
//                    
//                    categoryToUse = selectedCategory.isEmpty ? autoCategory : selectedCategory
//                    
//                    onConfirm(amountToDeduct, categoryToUse)
//                    showResult = false
//                }
//                .padding()
//                .frame(maxWidth: .infinity)
//                .background(Color.orange)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//            }
//            .padding(.horizontal)
//            
//            Spacer()
//        }
//        .padding()
//        .background(
//            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//        )
//        .presentationDetents([.medium, .large])
//        .onAppear {
//            selectedCategory = autoCategory
//        }
//    }
//}
//
//struct SalaryView_Previews: PreviewProvider {
//    static var previews: some View {
//        SalaryView()
//    }
//}























import SwiftUI
import PhotosUI
import Vision
import AVFoundation

struct SalaryView: View {
    @State private var totalSalary: Double = 0
    @State private var remainingSalary: Double = 0
    @State private var salaryInput: String = ""
    @State private var deductionInput: String = ""
    @State private var showSalaryInput = false
    @State private var showDeductionInput = false
    @State private var scannedAmount: Double = 0
    @State private var scannedImage: UIImage?
    @State private var showScannedResult = false
    @State private var scannedText: String = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var showImagePicker = false
    @State private var expenseHistory: [Expense] = []
    @State private var budgetLimit: Double = 5000
    @State private var showBudgetAlert = false
    @State private var autoCategorizedCategory: String = ""
    @State private var selectedCategory: String = "مصروفات عامة"
    @State private var expenseDescription: String = ""
    
    // فئات المصروفات
    let categories = ["طعام", "مواصلات", "تسوق", "ترفيه", "فواتير", "صحة", "تعليم", "مصروفات عامة"]
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                // الدائرة المتحركة
                ZStack {
                    Circle()
                        .stroke(lineWidth: 20)
                        .opacity(0.3)
                        .foregroundColor(.gray)

                    Circle()
                        .trim(from: 0.0, to: progress)
                        .stroke(
                            AngularGradient(
                                gradient: Gradient(colors: [progressColor, progressColor.opacity(0.7)]),
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 20, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .animation(.easeInOut, value: progress)

                    VStack {
                        Text("المتبقي")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.caption)
                        Text("\(Int(remainingSalary)) EGP")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundColor(.white)

                        Text("\(Int(progress * 100))%")
                            .font(.headline)
                            .foregroundColor(.white.opacity(0.8))
                        
                        if remainingSalary < totalSalary * 0.2 {
                            Text("إنفاق مرتفع!")
                                .font(.caption)
                                .foregroundColor(.red)
                                .padding(.top, 5)
                        }
                    }
                }
                .frame(width: 250, height: 250)
                .padding(.bottom, 20)

                // ملخص سريع
                HStack(spacing: 15) {
                    VStack {
                        Text("الإجمالي")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                        Text("\(Int(totalSalary))")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue.opacity(0.3))
                    .cornerRadius(10)
                    
                    VStack {
                        Text("المصروفات")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                        Text("\(Int(totalSalary - remainingSalary))")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.red)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.3))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                .padding(.bottom, 10)

                Spacer()

                // صف الأزرار العلوي
                HStack(spacing: 15) {
                    // زر الإضافة
                    Button(action: {
                        showSalaryInput = true
                    }) {
                        HStack {
                            Image(systemName: "plus")
                                .font(.system(size: 20, weight: .bold))
                            Text("إضافة راتب")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .sheet(isPresented: $showSalaryInput) {
                        salaryInputView
                    }
                    
                    // زر مسح الفاتورة
                    Button(action: {
                        showImagePicker = true
                    }) {
                        HStack {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(0.8)
                            } else {
                                Image(systemName: "camera.fill")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            Text("مسح فاتورة")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(remainingSalary <= 0 ? Color.gray : Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(remainingSalary <= 0 || isLoading)
                    .sheet(isPresented: $showImagePicker) {
                        ImagePickerWithCamera(selectedImage: $scannedImage, onImagePicked: { image in
                            processScannedImage(image)
                        })
                    }
                }
                .padding(.horizontal)
                
                // صف الأزرار السفلي
                HStack(spacing: 15) {
                    // زر الخصم اليدوي
                    Button(action: {
                        showDeductionInput = true
                    }) {
                        HStack {
                            Image(systemName: "minus")
                                .font(.system(size: 20, weight: .bold))
                            Text("خصم يدوي")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(remainingSalary <= 0 ? Color.gray : Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(remainingSalary <= 0)
                    .sheet(isPresented: $showDeductionInput) {
                        deductionInputView
                    }
                    
                    // زر الإعادة
                    Button(action: {
                        resetSalary()
                    }) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 20, weight: .bold))
                            Text("إعادة تعيين")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                // زر عرض السجل
                if !expenseHistory.isEmpty {
                    NavigationLink(destination: ExpenseHistoryView(expenses: expenseHistory)) {
                        HStack {
                            Image(systemName: "list.bullet")
                                .font(.system(size: 18, weight: .bold))
                            Text("سجل المصروفات")
                            Spacer()
                            Text("\(expenseHistory.count)")
                                .font(.caption)
                                .padding(6)
                                .background(Color.orange)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                            Image(systemName: "chevron.left")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.5))
                        }
                        .padding()
                        .background(Color.black.opacity(0.7))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }
                
                if let error = errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                }
                
                Spacer()
            }
            .sheet(isPresented: $showScannedResult) {
                ScannedResultView(
                    scannedAmount: $scannedAmount,
                    scannedImage: $scannedImage,
                    scannedText: $scannedText,
                    showResult: $showScannedResult,
                    autoCategory: autoCategorizedCategory,
                    onConfirm: { amount, category in
                        deduct(amount: amount, category: category, description: "فاتورة ممسوحة - \(scannedText.prefix(30))...")
                    }
                )
            }
            .alert("تجاوز الميزانية!", isPresented: $showBudgetAlert) {
                Button("حسناً", role: .cancel) { }
            } message: {
                Text("لقد تجاوزت ميزانيتك الشهرية! الإنفاق الحالي: \(Int(totalSalary - remainingSalary)) جنيه")
            }
            .navigationTitle("مرتبي")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button(action: {
                            // تصدير البيانات
                            exportExpenseData()
                        }) {
                            Label("تصدير البيانات", systemImage: "square.and.arrow.up")
                        }
                        
                        Button(action: {
                            // إعدادات الميزانية
                            setBudgetLimit()
                        }) {
                            Label("تعيين الميزانية", systemImage: "chart.bar")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .foregroundColor(.orange)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
        )
    }
    
    // واجهة إدخال الراتب
    private var salaryInputView: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 25) {
                    Text("إدخال الراتب")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("المبلغ بالجنيه")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.headline)
                        
                        TextField("أدخل مبلغ الراتب", text: $salaryInput)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal)
                    
                    // أزرار سريعة للمبالغ الشائعة
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10) {
                        ForEach([2000, 3000, 5000, 7000, 10000, 15000], id: \.self) { amount in
                            Button("\(amount)") {
                                salaryInput = "\(amount)"
                            }
                            .padding(10)
                            .background(Color.blue.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .font(.subheadline)
                        }
                    }
                    .padding(.horizontal)
                    
                    Button("حفظ الراتب") {
                        if let amount = Double(salaryInput) {
                            totalSalary = amount
                            remainingSalary = amount
                            salaryInput = ""
                            showSalaryInput = false
                            
                            // إعادة تعيين السجل
                            expenseHistory.removeAll()
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .disabled(salaryInput.isEmpty)
                    
                    Spacer()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("إلغاء") {
                        showSalaryInput = false
                        salaryInput = ""
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }
    
    // واجهة إدخال الخصم
    private var deductionInputView: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Text("إدخال مصروف جديد")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("المبلغ بالجنيه")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.headline)
                        
                        TextField("أدخل المبلغ", text: $deductionInput)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("التصنيف")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.headline)
                        
                        Picker("التصنيف", selection: $selectedCategory) {
                            ForEach(categories, id: \.self) { category in
                                Text(category).tag(category)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("الوصف (اختياري)")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.headline)
                        
                        TextField("وصف المصروف", text: $expenseDescription)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal)
                    
                    Button("خصم") {
                        if let amount = Double(deductionInput) {
                            let description = expenseDescription.isEmpty ? "مصروف يدوي - \(selectedCategory)" : expenseDescription
                            deduct(amount: amount, category: selectedCategory, description: description)
                            deductionInput = ""
                            expenseDescription = ""
                            showDeductionInput = false
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .disabled(deductionInput.isEmpty)
                    
                    Spacer()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("إلغاء") {
                        showDeductionInput = false
                        deductionInput = ""
                        expenseDescription = ""
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }

    // نسبة الراتب المتبقي
    var progress: CGFloat {
        guard totalSalary > 0 else { return 0 }
        return CGFloat(remainingSalary / totalSalary)
    }
    
    // لون الدائرة حسب النسبة
    var progressColor: Color {
        switch progress {
        case 0.7...1.0: return .green
        case 0.4..<0.7: return .orange
        default: return .red
        }
    }

    // خصم جزء من الراتب مع التصنيف
    func deduct(amount: Double, category: String, description: String) {
        withAnimation {
            remainingSalary = max(remainingSalary - amount, 0)
            
            // إضافة للسجل
            let newExpense = Expense(
                amount: amount,
                category: category,
                description: description,
                date: Date(),
                image: scannedImage
            )
            expenseHistory.insert(newExpense, at: 0)
            
            // الحفظ التلقائي في الأهداف (10% من المصروفات تتحول لمدخرات)
            let savingsAmount = amount * 0.1
            if savingsAmount > 0 {
                autoSaveToGoals(amount: savingsAmount, category: category)
            }
            
            // التحقق من الميزانية
            checkBudgetAlert()
        }
    }
    
    // الحفظ التلقائي في الأهداف
    private func autoSaveToGoals(amount: Double, category: String) {
        // في التطبيق الحقيقي بتكون مرتبطة بنظام الأهداف
        print("تم توفير \(Int(amount)) جنيه للأهداف من تصنيف \(category)")
        
        // يمكن إضافة إشعار هنا
        let alert = UIAlertController(
            title: "تم التوفير تلقائياً!",
            message: "تم تخصيص \(Int(amount)) جنيه من هذا المصروف للأهداف المالية",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "حسناً", style: .default))
        
        // عرض الإشعار
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            rootViewController.present(alert, animated: true)
        }
    }
    
    // إعادة تعيين الراتب
    func resetSalary() {
        withAnimation {
            totalSalary = 0
            remainingSalary = 0
            errorMessage = nil
            expenseHistory.removeAll()
            showBudgetAlert = false
        }
    }
    
    // التحقق من تجاوز الميزانية
    private func checkBudgetAlert() {
        let totalSpent = totalSalary - remainingSalary
        if totalSpent > budgetLimit && !showBudgetAlert {
            showBudgetAlert = true
        }
    }
    
    // تعيين الميزانية
    private func setBudgetLimit() {
        let alert = UIAlertController(
            title: "تعيين الميزانية الشهرية",
            message: "أدخل الحد الأقصى للمصروفات الشهرية",
            preferredStyle: .alert
        )
        
        alert.addTextField { textField in
            textField.placeholder = "المبلغ بالجنيه"
            textField.keyboardType = .decimalPad
            textField.text = "\(Int(budgetLimit))"
        }
        
        alert.addAction(UIAlertAction(title: "حفظ", style: .default) { _ in
            if let text = alert.textFields?.first?.text, let amount = Double(text) {
                budgetLimit = amount
            }
        })
        
        alert.addAction(UIAlertAction(title: "إلغاء", style: .cancel))
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            rootViewController.present(alert, animated: true)
        }
    }
    
    // تصدير البيانات
    private func exportExpenseData() {
        var exportText = "سجل المصروفات\n\n"
        exportText += "التاريخ,المبلغ,التصنيف,الوصف\n"
        
        for expense in expenseHistory {
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .short
            dateFormatter.timeStyle = .short
            dateFormatter.locale = Locale(identifier: "ar")
            
            let dateString = dateFormatter.string(from: expense.date)
            exportText += "\(dateString),\(expense.amount),\(expense.category),\(expense.description)\n"
        }
        
        // مشاركة النص
        let activityVC = UIActivityViewController(activityItems: [exportText], applicationActivities: nil)
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            rootViewController.present(activityVC, animated: true)
        }
    }
    
    // نظام التصنيف التلقائي
    private func autoCategorizeExpense(_ amount: Double, description: String) -> String {
        let lowercasedDescription = description.lowercased()
        
        // فئات الإنفاق مع الكلمات المفتاحية
        let categories: [(name: String, keywords: [String])] = [
            ("طعام", ["مطعم", "وجبة", "اكل", "مأكولات", "سوبرماركت", "سوق", "غذاء", "طعام", "مشروبات", "كافيه", "مقاهي"]),
            ("مواصلات", ["بنزين", "وقود", "تكسي", "أوتوبيس", "مترو", "مواصلات", "سيارة", "تاكسي", "مواصلات", "بوليس", "توصيل"]),
            ("تسوق", ["ملابس", "أحذية", "هاردوير", "سوفتوير", "تسوق", "ماركت", "شراء", "ماركت", "ملابس", "أجهزة", "إلكترونيات"]),
            ("ترفيه", ["سينما", "ملهى", "حديقة", "تلفزيون", "نت", "ألعاب", "ترفيه", "نادي", "رياضة", "سفر", "رحلة"]),
            ("فواتير", ["كهرباء", "ماء", "غاز", "تليفون", "انترنت", "فورة", "كهرباء", "مياه", "غاز", "إتصالات"]),
            ("صحة", ["صيدلية", "دكتور", "مستشفى", "تحليل", "علاج", "أدوية", "صحة", "مستشفى", "عيادة", "طبيب"]),
            ("تعليم", ["كتاب", "كورس", "دراسة", "مدرسة", "جامعة", "تعليم", "دراسة", "كتب", "مكتبة", "دورة"])
        ]
        
        for category in categories {
            for keyword in category.keywords {
                if lowercasedDescription.contains(keyword) {
                    return category.name
                }
            }
        }
        
        // إذا لم يتم التعرف، نستخدم التصنيف حسب المبلغ
        return categorizeByAmount(amount)
    }
    
    private func categorizeByAmount(_ amount: Double) -> String {
        switch amount {
        case 0...100: return "مصروفات بسيطة"
        case 101...500: return "مشتريات متوسطة"
        case 501...1000: return "مشتريات كبيرة"
        default: return "مشتريات رئيسية"
        }
    }
    
    // معالجة الصورة الممسوحة باستخدام الذكاء الاصطناعي
    private func processScannedImage(_ image: UIImage) {
        isLoading = true
        errorMessage = nil
        
        // استخدام Vision Framework لتحليل النص
        guard let cgImage = image.cgImage else {
            errorMessage = "لا يمكن معالجة الصورة"
            isLoading = false
            return
        }
        
        let request = VNRecognizeTextRequest { request, error in
            DispatchQueue.main.async {
                self.isLoading = false
                
                if let error = error {
                    self.errorMessage = "خطأ في التعرف على النص: \(error.localizedDescription)"
                    return
                }
                
                guard let observations = request.results as? [VNRecognizedTextObservation] else {
                    self.errorMessage = "لم يتم العثور على نص في الصورة"
                    return
                }
                
                let extractedText = observations.compactMap { observation in
                    observation.topCandidates(1).first?.string
                }.joined(separator: " ")
                
                self.scannedText = extractedText
                self.scannedImage = image
                
                // البحث عن المبلغ في النص المستخرج باستخدام الذكاء الاصطناعي المتقدم
                if let amount = self.advancedAmountExtraction(extractedText) {
                    self.scannedAmount = amount
                    
                    // التصنيف التلقائي
                    self.autoCategorizedCategory = self.autoCategorizeExpense(amount, description: extractedText)
                    
                    self.showScannedResult = true
                } else {
                    self.errorMessage = "لم يتم العثور على مبلغ في الفاتورة"
                    self.scannedAmount = 0
                    self.autoCategorizedCategory = "غير مصنف"
                    self.showScannedResult = true
                }
            }
        }
        
        // تحسين إعدادات التعرف على النص للفواتير
        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = true
        request.recognitionLanguages = ["ar", "en"] // العربية والإنجليزية
        
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                try handler.perform([request])
            } catch {
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = "خطأ في معالجة الصورة: \(error.localizedDescription)"
                }
            }
        }
    }
    
    // استخراج المبلغ باستخدام خوارزمية متقدمة
    private func advancedAmountExtraction(_ text: String) -> Double? {
        let patterns = [
            // أنماط الفواتير العربية
            "([٠-٩0-9]+[.,]?[٠-٩0-9]*)\\s*(جنيه|EGP|ج\\.?|£|L\\.?E?\\s*\\.?|ل\\.?)",
            "إجمالي\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
            "المجموع\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
            "مبلغ\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
            "المبلغ\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
            "القيمة\\s*:?\\s*([٠-٩0-9]+[.,]?[٠-٩0-9]*)",
            
            // أنماط الفواتير الإنجليزية
            "Total\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
            "Amount\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
            "EGP\\s*([0-9]+[.,]?[0-9]*)",
            "L\\.E\\s*([0-9]+[.,]?[0-9]*)",
            "Price\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
            "Cost\\s*:?\\s*([0-9]+[.,]?[0-9]*)",
            
            // البحث عن أرقام كبيرة (أكثر من 10) والتي قد تمثل المبلغ الإجمالي
            "\\b([١-٩1-9][٠-٩0-9]{2,}|[٢-٩2-9][٠-٩0-9]{2,})\\b"
        ]
        
        var foundAmounts: [Double] = []
        
        for pattern in patterns {
            if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) {
                let matches = regex.matches(in: text, range: NSRange(text.startIndex..., in: text))
                
                for match in matches {
                    for rangeIndex in 1..<match.numberOfRanges {
                        let range = match.range(at: rangeIndex)
                        if range.location != NSNotFound,
                           let swiftRange = Range(range, in: text) {
                            let amountString = String(text[swiftRange])
                            if let amount = cleanAndConvertAmount(amountString) {
                                foundAmounts.append(amount)
                            }
                        }
                    }
                }
            }
        }
        
        // اختيار أكبر مبلغ (عادةً المبلغ الإجمالي)
        return foundAmounts.max()
    }
    
    private func cleanAndConvertAmount(_ amountString: String) -> Double? {
        // تنظيف الرقم وتحويله
        let cleanString = amountString
            .replacingOccurrences(of: "٫", with: ".") // النقاط العربية
            .replacingOccurrences(of: "٬", with: "") // الفواصل العربية
            .replacingOccurrences(of: ",", with: "") // الفواصل الإنجليزية
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "جنية", with: "")
            .replacingOccurrences(of: "جنيه", with: "")
            .replacingOccurrences(of: "EGP", with: "")
            .replacingOccurrences(of: "L.E", with: "")
            .replacingOccurrences(of: "LE", with: "")
            .replacingOccurrences(of: "£", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        // تحويل الأرقام العربية إلى إنجليزية
        let englishNumbers = convertArabicNumbersToEnglish(cleanString)
        
        return Double(englishNumbers)
    }
    
    private func convertArabicNumbersToEnglish(_ text: String) -> String {
        let arabicNumbers: [Character: Character] = [
            "٠": "0", "١": "1", "٢": "2", "٣": "3",
            "٤": "4", "٥": "5", "٦": "6", "٧": "7",
            "٨": "8", "٩": "9"
        ]
        
        return String(text.map { arabicNumbers[$0] ?? $0 })
    }
}

// نموذج المصروف
struct Expense: Identifiable {
    let id = UUID()
    let amount: Double
    let category: String
    let description: String
    let date: Date
    let image: UIImage?
}

// شاشة سجل المصروفات
struct ExpenseHistoryView: View {
    let expenses: [Expense]
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            if expenses.isEmpty {
                VStack {
                    Image(systemName: "list.bullet.rectangle")
                        .font(.system(size: 60))
                        .foregroundColor(.gray)
                    Text("لا توجد مصروفات مسجلة")
                        .foregroundColor(.white)
                        .font(.title2)
                }
            } else {
                VStack {
                    // إحصائيات سريعة
                    HStack {
                        VStack {
                            Text("إجمالي المصروفات")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                            Text("\(Int(totalExpenses)) جنيه")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.red)
                        }
                        
                        Spacer()
                        
                        VStack {
                            Text("عدد المصروفات")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                            Text("\(expenses.count)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.orange)
                        }
                    }
                    .padding()
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(expenses) { expense in
                                ExpenseRow(expense: expense)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
        .navigationTitle("سجل المصروفات")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("رجوع") {
                    presentationMode.wrappedValue.dismiss()
                }
                .foregroundColor(.orange)
            }
        }
    }
    
    private var totalExpenses: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
}

struct ExpenseRow: View {
    let expense: Expense
    
    var body: some View {
        HStack(spacing: 15) {
            // أيقونة التصنيف
            ZStack {
                Circle()
                    .fill(categoryColor)
                    .frame(width: 40, height: 40)
                
                Image(systemName: categoryIcon)
                    .foregroundColor(.white)
                    .font(.system(size: 18))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.category)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(expense.description)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(1)
                
                Text(expense.date, style: .date)
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.5))
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text("\(Int(expense.amount)) جنيه")
                    .font(.headline)
                    .foregroundColor(.red)
                
                Text(expense.date, style: .time)
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.5))
            }
        }
        .padding()
        .background(Color.black.opacity(0.7))
        .cornerRadius(12)
    }
    
    private var categoryColor: Color {
        switch expense.category {
        case "طعام": return .blue
        case "مواصلات": return .green
        case "تسوق": return .orange
        case "ترفيه": return .purple
        case "فواتير": return .red
        case "صحة": return .pink
        case "تعليم": return .yellow
        default: return .gray
        }
    }
    
    private var categoryIcon: String {
        switch expense.category {
        case "طعام": return "fork.knife"
        case "مواصلات": return "car.fill"
        case "تسوق": return "cart.fill"
        case "ترفيه": return "film.fill"
        case "فواتير": return "doc.text.fill"
        case "صحة": return "heart.fill"
        case "تعليم": return "book.fill"
        default: return "tag.fill"
        }
    }
}

// مكون لالتقاط الصور باستخدام الكاميرا أو المعرض
struct ImagePickerWithCamera: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?
    var onImagePicked: (UIImage) -> Void
    @Environment(\.presentationMode) private var presentationMode
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .camera
        picker.cameraCaptureMode = .photo
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePickerWithCamera
        
        init(_ parent: ImagePickerWithCamera) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
                parent.onImagePicked(image)
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

// شاشة عرض نتيجة المسح المحدثة
struct ScannedResultView: View {
    @Binding var scannedAmount: Double
    @Binding var scannedImage: UIImage?
    @Binding var scannedText: String
    @Binding var showResult: Bool
    var autoCategory: String
    var onConfirm: (Double, String) -> Void
    @State private var manualAmount: String = ""
    @State private var selectedCategory: String = ""
    @State private var categories = ["طعام", "مواصلات", "تسوق", "ترفيه", "فواتير", "صحة", "تعليم", "مصروفات عامة"]
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(spacing: 20) {
                        if let image = scannedImage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 200)
                                .cornerRadius(10)
                                .padding(.horizontal)
                        }
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("النص المستخرج:")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text(scannedText)
                                .foregroundColor(.white.opacity(0.8))
                                .multilineTextAlignment(.leading)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(10)
                        }
                        .padding(.horizontal)
                        
                        if scannedAmount > 0 {
                            VStack(spacing: 15) {
                                Text("المبلغ المستخرج: \(Int(scannedAmount)) جنيه")
                                    .font(.title2)
                                    .foregroundColor(.orange)
                                    .padding(.top)
                                
                                if !autoCategory.isEmpty {
                                    HStack {
                                        Image(systemName: "sparkles")
                                            .foregroundColor(.yellow)
                                        Text("التصنيف التلقائي: \(autoCategory)")
                                            .foregroundColor(.yellow)
                                            .font(.subheadline)
                                    }
                                }
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("اختر التصنيف:")
                                        .foregroundColor(.white.opacity(0.8))
                                        .font(.headline)
                                    
                                    Picker("التصنيف", selection: $selectedCategory) {
                                        ForEach(categories, id: \.self) { category in
                                            Text(category).tag(category)
                                        }
                                    }
                                    .pickerStyle(WheelPickerStyle())
                                    .frame(height: 100)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                }
                                .padding(.horizontal)
                            }
                        } else {
                            VStack(spacing: 15) {
                                Text("لم يتم التعرف على المبلغ تلقائياً")
                                    .foregroundColor(.red)
                                    .font(.headline)
                                
                                TextField("أدخل المبلغ يدوياً", text: $manualAmount)
                                    .keyboardType(.decimalPad)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                    .padding(.horizontal)
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("اختر التصنيف:")
                                        .foregroundColor(.white.opacity(0.8))
                                        .font(.headline)
                                    
                                    Picker("التصنيف", selection: $selectedCategory) {
                                        ForEach(categories, id: \.self) { category in
                                            Text(category).tag(category)
                                        }
                                    }
                                    .pickerStyle(WheelPickerStyle())
                                    .frame(height: 100)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 20) {
                            Button("إلغاء") {
                                showResult = false
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.gray)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            
                            Button("تأكيد الخصم") {
                                let amountToDeduct: Double
                                let categoryToUse: String
                                
                                if scannedAmount > 0 {
                                    amountToDeduct = scannedAmount
                                } else if let manualAmountValue = Double(manualAmount) {
                                    amountToDeduct = manualAmountValue
                                } else {
                                    return
                                }
                                
                                categoryToUse = selectedCategory.isEmpty ? autoCategory : selectedCategory
                                
                                onConfirm(amountToDeduct, categoryToUse)
                                showResult = false
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                }
            }
            .navigationTitle("نتيجة المسح")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                selectedCategory = autoCategory.isEmpty ? "مصروفات عامة" : autoCategory
            }
        }
    }
}

struct SalaryView_Previews: PreviewProvider {
    static var previews: some View {
        SalaryView()
    }
}
