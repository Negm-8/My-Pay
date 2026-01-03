//
//
//
//
//import SwiftUI
//
//struct HomeView: View {
//    @State private var showAddView = false
//    @State private var showNotifications = false
//    @State private var tasks: [(String, Date, Bool, [(String, Double)], [UIImage])] = []
//    @State private var showDeleteConfirmation = false
//    @State private var taskToDeleteIndex: Int? = nil
//    @State private var searchText = ""
//    @State private var showSearchBar = false
//    @FocusState private var isSearchFieldFocused: Bool
//
//    var body: some View {
//        NavigationStack {
//            VStack {
//                // شريط البحث
//                if showSearchBar {
//                    HStack {
//                        TextField("ابحث بالتاريخ...", text: $searchText)
//                            .padding(8)
//                            .background(Color.white.opacity(0.3))
//                            .cornerRadius(8)
//                            .foregroundColor(.white)
//                            .keyboardType(.numbersAndPunctuation)
//                            .focused($isSearchFieldFocused)
//                            .padding(.horizontal)
//                            .onChange(of: searchText) { newValue in
//                                filterTasks(by: newValue)
//                            }
//                        
//                        Button(action: {
//                            showSearchBar = false
//                            searchText = ""
//                        }) {
//                            Image(systemName: "xmark.circle.fill")
//                                .font(.system(size: 20))
//                                .foregroundColor(.white)
//                                .padding(.trailing)
//                        }
//                    }
//                    .padding(.top)
//                }
//
//                // المحتوى الرئيسي
//                if tasks.isEmpty {
//                    emptyTasksView
//                } else {
//                    tasksListView
//                }
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//            .background(
//                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
//                    .edgesIgnoringSafeArea(.all)
//            )
//            .navigationTitle("سجل المشتريات")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                // زر الإشعارات (على اليسار)
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button(action: {
//                        showNotifications = true
//                    }) {
//                        Image(systemName: "bell.fill")
//                            .font(.system(size: 20))
//                            .foregroundColor(.orange)
//                    }
//                }
//
//                // مجموعة الأزرار على اليمين
//                ToolbarItemGroup(placement: .navigationBarTrailing) {
//                    // زر البحث
//                    if tasks.count >= 3 {
//                        Button(action: {
//                            showSearchBar.toggle()
//                        }) {
//                            Image(systemName: "magnifyingglass")
//                                .font(.system(size: 18))
//                                .foregroundColor(.orange)
//                        }
//                    }
//                    
//                    // زر الإضافة
//                    Button(action: {
//                        showAddView = true
//                    }) {
//                        Image(systemName: "plus.circle.fill")
//                            .font(.system(size: 20))
//                            .foregroundColor(.orange)
//                    }
//                }
//            }
//            .sheet(isPresented: $showAddView) {
//                AddView(tasks: $tasks)
//                    .onDisappear {
//                        tasks.sort { $0.1 < $1.1 }
//                    }
//            }
//            .alert("تأكيد الحذف", isPresented: $showDeleteConfirmation) {
//                Button("حذف", role: .destructive) {
//                    if let index = taskToDeleteIndex {
//                        tasks.remove(at: index)
//                    }
//                }
//                Button("إلغاء", role: .cancel) {}
//            } message: {
//                Text("هل أنت متأكد من حذف هذا العنصر؟")
//            }
//            .navigationDestination(isPresented: $showNotifications) {
////                NotificationsView()
//            }
//        }
//    }
//
//    private var emptyTasksView: some View {
//        VStack(spacing: 20) {
//            Image(systemName: "cart.fill")
//                .resizable()
//                .scaledToFit()
//                .frame(width: 80, height: 80)
//                .foregroundColor(.gray.opacity(0.7))
//            
//            Text("لا توجد مشتريات")
//                .font(.title2)
//                .fontWeight(.semibold)
//                .foregroundColor(.white.opacity(0.8))
//            
//            Text("أضف مشترياتك الأولى لتبدء التسجيل")
//                .font(.subheadline)
//                .foregroundColor(.white.opacity(0.6))
//        }
//        .padding()
//    }
//
//    private var tasksListView: some View {
//        ScrollView {
//            LazyVStack(spacing: 12) {
//                ForEach(tasks.indices, id: \.self) { index in
//                    taskRow(index: index)
//                }
//            }
//            .padding(12)
//        }
//    }
//
//    private func taskRow(index: Int) -> some View {
//        let task = tasks[index]
//        let taskName = task.0
//        let taskDate = formatDate(task.1)
//        let totalAmount = task.3.reduce(0) { $0 + $1.1 }
//
//        return NavigationLink(destination: DetailsView(task: task)) {
//            HStack {
//                VStack(alignment: .leading, spacing: 6) {
//                    Text(taskName)
//                        .font(.headline)
//                        .foregroundColor(.white)
//                    
//                    Text(taskDate)
//                        .font(.subheadline)
//                        .foregroundColor(.white.opacity(0.7))
//                    
//                    Text("المجموع: \(Int(totalAmount)) جنيه")
//                        .font(.caption)
//                        .foregroundColor(.orange)
//                }
//                
//                Spacer()
//                
//                Image(systemName: "chevron.left")
//                    .font(.caption)
//                    .foregroundColor(.white.opacity(0.5))
//            }
//            .padding(16)
//            .background(
//                RoundedRectangle(cornerRadius: 12)
//                    .fill(Color.black.opacity(0.7))
//                    .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
//            )
//        }
//        .contextMenu {
//            Button(role: .destructive) {
//                taskToDeleteIndex = index
//                showDeleteConfirmation = true
//            } label: {
//                Label("حذف", systemImage: "trash.fill")
//            }
//        }
//    }
//
//    private func filterTasks(by searchText: String) {
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "d/M/yyyy"
//        dateFormatter.locale = Locale(identifier: "ar")
//
//        if let searchDate = dateFormatter.date(from: searchText) {
//            // في تطبيق حقيقي، هنا سيتم تصفية المهام من مصدر البيانات
//            // tasks = allTasks.filter { Calendar.current.isDate($0.1, inSameDayAs: searchDate) }
//        }
//    }
//
//    private func formatDate(_ date: Date) -> String {
//        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
//        formatter.locale = Locale(identifier: "ar")
//        return formatter.string(from: date)
//    }
//}
//
//struct HomeView_Previews: PreviewProvider {
//    static var previews: some View {
//        HomeView()
//    }
//}









import SwiftUI

struct HomeView: View {
    @State private var showAddView = false
    @State private var tasks: [(String, Date, Bool, [(String, Double)], [UIImage])] = []
    @State private var showDeleteConfirmation = false
    @State private var taskToDeleteIndex: Int? = nil
    @State private var searchText = ""
    @State private var showSearchBar = false
    @FocusState private var isSearchFieldFocused: Bool

    var body: some View {
        NavigationStack {
            VStack {
                // شريط البحث
                if showSearchBar {
                    HStack {
                        TextField("ابحث بالتاريخ...", text: $searchText)
                            .padding(8)
                            .background(Color.white.opacity(0.3))
                            .cornerRadius(8)
                            .foregroundColor(.white)
                            .keyboardType(.numbersAndPunctuation)
                            .focused($isSearchFieldFocused)
                            .padding(.horizontal)
                            .onChange(of: searchText) { newValue in
                                filterTasks(by: newValue)
                            }
                        
                        Button(action: {
                            showSearchBar = false
                            searchText = ""
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                                .padding(.trailing)
                        }
                    }
                    .padding(.top)
                }

                // المحتوى الرئيسي
                if tasks.isEmpty {
                    emptyTasksView
                } else {
                    tasksListView
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all)
            )
            .navigationTitle("سجل المشتريات")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // مجموعة الأزرار على اليمين
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    // زر البحث
                    if tasks.count >= 3 {
                        Button(action: {
                            showSearchBar.toggle()
                        }) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 18))
                                .foregroundColor(.orange)
                        }
                    }
                    
                    // زر الإضافة
                    Button(action: {
                        showAddView = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.orange)
                    }
                }
            }
            .sheet(isPresented: $showAddView) {
                AddView(tasks: $tasks)
                    .onDisappear {
                        tasks.sort { $0.1 < $1.1 }
                    }
            }
            .alert("تأكيد الحذف", isPresented: $showDeleteConfirmation) {
                Button("حذف", role: .destructive) {
                    if let index = taskToDeleteIndex {
                        tasks.remove(at: index)
                    }
                }
                Button("إلغاء", role: .cancel) {}
            } message: {
                Text("هل أنت متأكد من حذف هذا العنصر؟")
            }
        }
    }

    private var emptyTasksView: some View {
        VStack(spacing: 20) {
            Image(systemName: "cart.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.gray.opacity(0.7))
            
            Text("لا توجد مشتريات")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white.opacity(0.8))
            
            Text("أضف مشترياتك الأولى لتبدء التسجيل")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
    }

    private var tasksListView: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(tasks.indices, id: \.self) { index in
                    taskRow(index: index)
                }
            }
            .padding(12)
        }
    }

    private func taskRow(index: Int) -> some View {
        let task = tasks[index]
        let taskName = task.0
        let taskDate = formatDate(task.1)
        let totalAmount = task.3.reduce(0) { $0 + $1.1 }

        return NavigationLink(destination: DetailsView(task: task)) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(taskName)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text(taskDate)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text("المجموع: \(Int(totalAmount)) جنيه")
                        .font(.caption)
                        .foregroundColor(.orange)
                }
                
                Spacer()
                
                Image(systemName: "chevron.left")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.5))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.black.opacity(0.7))
                    .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
            )
        }
        .contextMenu {
            Button(role: .destructive) {
                taskToDeleteIndex = index
                showDeleteConfirmation = true
            } label: {
                Label("حذف", systemImage: "trash.fill")
            }
        }
    }

    private func filterTasks(by searchText: String) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "d/M/yyyy"
        dateFormatter.locale = Locale(identifier: "ar")

        if let searchDate = dateFormatter.date(from: searchText) {
            // في تطبيق حقيقي، هنا سيتم تصفية المهام من مصدر البيانات
            // tasks = allTasks.filter { Calendar.current.isDate($0.1, inSameDayAs: searchDate) }
        }
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "ar")
        return formatter.string(from: date)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
