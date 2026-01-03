//
//  NotificationsView.swift
//  MyPay
//
//  Created by abdallah negm on 15/10/2025.
//
//import SwiftUI
//
//struct NotificationsView: View {
//    var body: some View {
//        VStack(spacing: 16) {
//            // ✅ عنوان الصفحة
//            Text(" الإشعارات")
//                .font(.largeTitle)
//                .fontWeight(.bold)
//                .foregroundColor(.white)
//                .padding(.top, 40)
//
//            ScrollView {
//                VStack(spacing: 16) {
//                    MessageBubble(text: "اسكودا علام نزل ١٠٠ الف جنيه علي بعض الموديلات")
//                    MessageBubble(text: " سعر جرام الذهب زاد")
//                    
//                    // يمكنك إضافة المزيد من الإشعارات هنا
//                }
//                .padding(.horizontal, 16)
//                .padding(.bottom, 30)
//            }
//
//            Spacer()
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(
//            LinearGradient(
//                gradient: Gradient(colors: [Color.black, Color.gray]),
//                startPoint: .top,
//                endPoint: .bottom
//            )
//            .edgesIgnoringSafeArea(.all)
//        )
//    }
//}
//
//// ✅ فقاعة الإشعار مع محاذاة من اليمين
//struct MessageBubble: View {
//    let text: String
//
//    var body: some View {
//        Text(text)
//            .font(.title3)
//            .foregroundColor(.white)
//            .padding()
//            .frame(maxWidth: .infinity, alignment: .trailing) // لمحاذاة المحتوى للنهاية (يمين)
//            .multilineTextAlignment(.trailing) // محاذاة الأسطر المتعددة أيضًا
//            .background(Color.black.opacity(0.75))
//            .cornerRadius(16)
//    }
//}
//
//struct NotificationsView_Previews: PreviewProvider {
//    static var previews: some View {
//        NotificationsView()
//    }
//}
