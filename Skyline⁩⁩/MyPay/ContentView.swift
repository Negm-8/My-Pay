//
//  ContentView.swift
//  Skyline
//
//  Created by abdallah negm on 20/12/2024.
//

//import SwiftUI
//import FirebaseAuth
//
//// تعريف SignInViewModel
//class SignInViewModel: ObservableObject {
//    @Published var errorMessage: String?
//
//    func signIn(email: String, password: String) {
//        // التحقق من صحة الإدخال
//        guard !email.isEmpty, !password.isEmpty else {
//            errorMessage = "Email and password cannot be empty."
//            return
//        }
//
//        // تسجيل الدخول باستخدام Firebase
//        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
//            if let error = error {
//                // عرض رسالة الخطأ
//                DispatchQueue.main.async {
//                    self.errorMessage = error.localizedDescription
//                }
//            } else {
//                // نجاح تسجيل الدخول
//                DispatchQueue.main.async {
//                    self.errorMessage = nil
//                    print("Successfully logged in!")
//                }
//            }
//        }
//    }
//}
//
//struct ContentView: View {
//    @State private var email = ""
//    @State private var password = ""
//    @StateObject private var viewModel = SignInViewModel()
//
//    var body: some View {
//        ZStack {
//            // خلفية الصفحة
//            Color(.systemGray6)
//                .ignoresSafeArea()
//
//            VStack(spacing: 20) {
//                // عنوان الصفحة
//                Text("Welcome Back!")
//                    .font(.largeTitle)
//                    .fontWeight(.bold)
//                    .foregroundColor(.black)
//
//                Text("Login to your account")
//                    .font(.subheadline)
//                    .foregroundColor(.gray)
//
//                // حقول الإدخال
//                VStack(spacing: 16) {
//                    // حقل إدخال البريد الإلكتروني
//                    TextField("Email", text: $email)
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(10)
//                        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
//                        .keyboardType(.emailAddress)
//                        .autocapitalization(.none)
//
//                    // حقل إدخال كلمة المرور
//                    SecureField("Password", text: $password)
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(10)
//                        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
//                        .autocapitalization(.none)
//                }
//
//                // زر تسجيل الدخول
//                Button(action: {
//                    viewModel.signIn(email: email, password: password)
//                }) {
//                    Text("Login")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .cornerRadius(10)
//                        .shadow(color: Color.blue.opacity(0.4), radius: 5, x: 0, y: 2)
//                }
//                .padding(.top, 10)
//
//                // رسالة الخطأ إن وجدت
//                if let errorMessage = viewModel.errorMessage {
//                    Text(errorMessage)
//                        .foregroundColor(.red)
//                        .font(.subheadline)
//                        .multilineTextAlignment(.center)
//                        .padding(.horizontal)
//                }
//
//                // خيار "نسيت كلمة المرور؟"
//                Button(action: {
//                    // إضافة الإجراء الخاص باستعادة كلمة المرور هنا
//                }) {
//                    Text("Forgot Password?")
//                        .font(.subheadline)
//                        .foregroundColor(.blue)
//                }
//                .padding(.top, 10)
//
//                Spacer()
//
//                // خيار "إنشاء حساب جديد"
//                HStack {
//                    Text("Don’t have an account?")
//                        .foregroundColor(.gray)
//                        .font(.subheadline)
//
//                    Button(action: {
//                        // الانتقال إلى صفحة التسجيل
//                    }) {
//                        Text("Sign Up")
//                            .font(.subheadline)
//                            .foregroundColor(.blue)
//                            .fontWeight(.bold)
//                    }
//                }
//            }
//            .padding()
//        }
//    }
//}
//
//// عرض معاينة
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView()
//    }
//}
