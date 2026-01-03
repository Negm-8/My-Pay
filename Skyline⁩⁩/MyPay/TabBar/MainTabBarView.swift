





//import SwiftUI
//
//struct MainTabBarView: View {
//    @State private var selectedTab: Int = 0
//
//    var body: some View {
//        TabView(selection: $selectedTab) {
//            // التبويب الأول - الصفحة الرئيسية
//            NavigationStack {
//                HomeView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "house.fill")
//                    Text("الرئيسية")
//                }
//            }
//            .tag(0)
//
//            // التبويب الثاني - المرتب
//            NavigationStack {
//                SalaryView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "dollarsign.circle.fill")
//                    Text("مرتبي")
//                }
//            }
//            .tag(1)
//
//            // التبويب الثالث - المهام
//            NavigationStack {
//                ToDoView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "checklist")
//                    Text("الفواتير")
//                }
//            }
//            .tag(2)
//            
//            // التبويب الرابع - الإشعارات
//            NavigationStack {
//                NotificationsView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "bell.fill")
//                    Text("الإشعارات")
//                }
//            }
//            .tag(3)
//            
//            // التبويب الخامس - البروفايل
//            NavigationStack {
//                LoginView()
//            }
//            .tabItem {
//                VStack {
//                    Image(systemName: "person.circle.fill")
//                    Text("حسابي")
//                }
//            }
//            .tag(4)
//        }
//        .onAppear {
//            // تحسين مظهر شريط التبويبات
//            let appearance = UITabBarAppearance()
//            appearance.configureWithOpaqueBackground()
//            appearance.backgroundColor = .systemGray6
//            
//            UITabBar.appearance().standardAppearance = appearance
//            UITabBar.appearance().scrollEdgeAppearance = appearance
//            
//            // تعيين الألوان
//            UITabBar.appearance().unselectedItemTintColor = .black
//            UITabBar.appearance().tintColor = .orange
//        }
//        .accentColor(.orange)
//    }
//}
//
//struct MainTabBarView_Previews: PreviewProvider {
//    static var previews: some View {
//        MainTabBarView()
//    }
//}






import SwiftUI

struct MainTabBarView: View {
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            // التبويب الأول - الصفحة الرئيسية
            NavigationStack {
                HomeView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "house.fill")
                    Text("المشتريات")
                }
            }
            .tag(0)

            // التبويب الثاني - التحليل
            NavigationStack {
                SpendingAnalysisView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "chart.pie.fill")
                    Text("التحليل")
                }
            }
            .tag(1)

            // التبويب الثالث - المرتب
            NavigationStack {
                SalaryView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "dollarsign.circle.fill")
                    Text("مرتبي")
                }
            }
            .tag(2)

            // التبويب الرابع - الأهداف
            NavigationStack {
                FinancialGoalsView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "flag.fill")
                    Text("الأهداف")
                }
            }
            .tag(3)
            
            // التبويب الخامس - التنبيهات
            NavigationStack {
                SmartAlertsView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "bell.fill")
                    Text("التنبيهات")
                }
            }
            .tag(4)
            
            // التبويب الخامس - البروفايل
            NavigationStack {
                LoginView()
            }
            .tabItem {
                VStack {
                    Image(systemName: "person.circle.fill")
                    Text("حسابي")
                }
            }
            .tag(5)
        }
            
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = .systemGray6
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
            
            UITabBar.appearance().unselectedItemTintColor = .black
            UITabBar.appearance().tintColor = .orange
        }
        .accentColor(.orange)
    }
}

struct MainTabBarView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabBarView()
    }
}
