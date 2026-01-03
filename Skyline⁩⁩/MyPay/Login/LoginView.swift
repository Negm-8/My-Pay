//
//  LoginView.swift
//  Muscle
//
//  
//

//import SwiftUI
//import FirebaseAuth
//
//extension UIApplication {
//    func endEditing() {
//        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
//    }
//}
//
//class SignInViewModel: ObservableObject {
//    @Published var isLoggedIn = false
//    @Published var userEmail: String?
//    @Published var errorMessage: String?
//    @Published var isShowingOTPField = false
//
//    // Sign In with email and password
//    func signIn(email: String, password: String) {
//        Auth.auth().signIn(withEmail: email, password: password) { result, error in
//            if let error = error {
//                self.errorMessage = error.localizedDescription
//                return
//            }
//            self.isLoggedIn = true
//            self.userEmail = result?.user.email
//        }
//    }
//
//    // Sign In with phone number
//    func signInWithPhone(phoneNumber: String, completion: @escaping (Bool) -> Void) {
//        Auth.auth().settings?.isAppVerificationDisabledForTesting = true // Disable verification for testing
//        PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { verificationID, error in
//            if let error = error {
//                self.errorMessage = error.localizedDescription
//                completion(false)
//                return
//            }
//            UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
//            self.isShowingOTPField = true
//            completion(true)
//        }
//    }
//
//    // Verify OTP Code
//    func verifyCode(_ code: String) {
//        guard let verificationID = UserDefaults.standard.string(forKey: "authVerificationID") else {
//            errorMessage = "Verification ID not found."
//            return
//        }
//
//        let credential = PhoneAuthProvider.provider().credential(
//            withVerificationID: verificationID,
//            verificationCode: code
//        )
//
//        Auth.auth().signIn(with: credential) { result, error in
//            if let error = error {
//                self.errorMessage = error.localizedDescription
//                return
//            }
//            self.isLoggedIn = true
//            self.userEmail = result?.user.email
//        }
//    }
//
//    func signOut() {
//        try? Auth.auth().signOut()
//        isLoggedIn = false
//        userEmail = nil
//    }
//}
//
//struct LoginView: View {
//    @State private var email = ""
//    @State private var password = ""
//    @State private var phoneNumber = ""
//    @State private var countryCode = "+20" // الكود الافتراضي لمصر
//    @State private var otpCode = ""
//    @State private var isPhoneLogin = false
//    @StateObject private var viewModel = SignInViewModel()
//
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                LinearGradient(gradient: Gradient(colors: [Color.black, Color.gray]),
//                               startPoint: .top, endPoint: .bottom)
//                    .edgesIgnoringSafeArea(.all)
//                    .onTapGesture {
//                        UIApplication.shared.endEditing() // إخفاء لوحة المفاتيح
//                    }
//
//                if viewModel.isLoggedIn {
//                    loggedInView
//                } else {
//                    loginFormView
//                }
//            }
//            .alert(item: Binding(
//                get: { viewModel.errorMessage.map { ErrorWrapper(message: $0) } },
//                set: { _ in viewModel.errorMessage = nil }
//            )) { error in
//                Alert(title: Text("Error"), message: Text(error.message), dismissButton: .default(Text("OK")))
//            }
//        }
//    }
//
//    private var loggedInView: some View {
//        VStack(spacing: 20) {
//            Text("Welcome, \(viewModel.userEmail ?? "User")!")
//                .font(.largeTitle)
//                .fontWeight(.bold)
//                .foregroundColor(.orange)
//
//            Button("Log Out") {
//                viewModel.signOut()
//            }
//            .buttonStyle(.borderedProminent)
//            .tint(.red)
//        }
//        .padding()
//    }
//
//    private var loginFormView: some View {
//        VStack(spacing: 20) {
//            Text("Welcome Back!")
//                .font(.largeTitle)
//                .fontWeight(.bold)
//                .foregroundColor(.orange)
//
//            Picker("Login Method", selection: $isPhoneLogin) {
//                Text("Email").tag(false)
//                Text("Phone").tag(true)
//            }
//            .pickerStyle(.segmented)
//            .padding()
//
//            if isPhoneLogin {
//                phoneLoginView
//            } else {
//                emailLoginView
//            }
//
//            if let errorMessage = viewModel.errorMessage {
//                Text(errorMessage)
//                    .foregroundColor(.red)
//                    .font(.subheadline)
//                    .multilineTextAlignment(.center)
//            }
//
//            Spacer()
//
//            HStack {
//                Text("Don't have an account?")
//                    .foregroundColor(.white.opacity(0.7))
//                Button("Sign Up") {
//                    // Handle sign up navigation
//                }
//                .foregroundColor(.orange)
//            }
//        }
//        .padding()
//    }
//
//    private var emailLoginView: some View {
//        VStack(spacing: 16) {
//            TextField("Email", text: $email)
//                .textFieldStyle(RoundedBorderTextFieldStyle())
//                .keyboardType(.emailAddress)
//                .autocapitalization(.none)
//
//            SecureField("Password", text: $password)
//                .textFieldStyle(RoundedBorderTextFieldStyle())
//
//            Button("Login") {
//                viewModel.signIn(email: email, password: password)
//            }
//            .buttonStyle(.borderedProminent)
//            .tint(.orange)
//        }
//    }
//
//    private var phoneLoginView: some View {
//        VStack(spacing: 16) {
//            HStack {
//                TextField("+XX", text: $countryCode)
//                    .frame(width: 60)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
//                    .keyboardType(.phonePad)
//
//                TextField("Phone Number", text: $phoneNumber)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
//                    .keyboardType(.phonePad)
//            }
//
//            if viewModel.isShowingOTPField {
//                TextField("OTP Code", text: $otpCode)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
//                    .keyboardType(.numberPad)
//
//                Button("Verify Code") {
//                    viewModel.verifyCode(otpCode)
//                }
//                .buttonStyle(.borderedProminent)
//                .tint(.orange)
//            } else {
//                Button("Send Code") {
//                    let fullPhoneNumber = "\(countryCode)\(phoneNumber)"
//                    viewModel.signInWithPhone(phoneNumber: fullPhoneNumber) { success in
//                        if !success {
//                            // Handle failure (e.g., show error message)
//                        }
//                    }
//                }
//                .buttonStyle(.borderedProminent)
//                .tint(.orange)
//            }
//        }
//    }
//}
//
//struct ErrorWrapper: Identifiable {
//    let id = UUID()
//    let message: String
//}
//
//struct LoginView_Previews: PreviewProvider {
//    static var previews: some View {
//        LoginView()
//    }
//}



//import SwiftUI
//import GoogleSignIn
//import GoogleSignInSwift
//import FirebaseAuth
//import _AuthenticationServices_SwiftUI
//import Firebase
//
//struct Login: View {
//    @StateObject var loginModel: LoginViewModel = .init()
//    
//    var body: some View {
//        NavigationView {
//            ZStack {
//                Color.gray.opacity(0.9).ignoresSafeArea()
//                
//                ScrollView(.vertical, showsIndicators: false) {
//                    VStack(alignment: .center, spacing: 20) {
//                        // Mobile Number Field
//                        VStack(alignment: .leading, spacing: 8) {
//                            Text("Phone Number")
//                                .font(.caption)
//                                .foregroundColor(.white)
//                            
//                            HStack {
//                                Image(systemName: "phone.fill")
//                                    .foregroundColor(.gray)
//                                
//                                TextField("+20 100 000 000", text: $loginModel.mobileNO)
//                                    .keyboardType(.phonePad)
//                                    .disabled(loginModel.showOTPField)
//                                    .opacity(loginModel.showOTPField ? 0.4 : 1)
//                                    .foregroundColor(.white)
//                            }
//                            .padding()
//                            .background(Color.black)
//                            .cornerRadius(10)
//                            .shadow(radius: 5)
//                        }
//                        .padding(.top, 20)
//                        
//                        // OTP Field
//                        if loginModel.showOTPField {
//                            VStack(alignment: .leading, spacing: 8) {
//                                Text("Code")
//                                    .font(.caption)
//                                    .foregroundColor(.white)
//                                
//                                HStack {
//                                    Image(systemName: "lock.fill")
//                                        .foregroundColor(.gray)
//                                    
//                                    TextField("Code", text: $loginModel.otpCode)
//                                        .keyboardType(.numberPad)
//                                }
//                                .padding()
//                                .background(Color.black)
//                                .cornerRadius(10)
//                                .shadow(radius: 5)
//                                .foregroundColor(.white)
//                            }
//                            .padding(.top, 5)
//                            
//                            // Change Button
//                            Button("Change") {
//                                withAnimation {
//                                    loginModel.showOTPField = false
//                                    loginModel.otpCode = ""
//                                    loginModel.CLIENT_CODE = ""
//                                }
//                            }
//                            .foregroundColor(.orange)
//                            .padding(.top, 10)
//                        }
//                        
//                        // Get/Verify OTP Button
//                        Button(action: loginModel.showOTPField ? loginModel.verifyOTPCode : loginModel.getOTPCode) {
//                            HStack(spacing: 15) {
//                                Text(loginModel.showOTPField ? "Verify Code" : "Get Code")
//                                    .fontWeight(.semibold)
//                                Image(systemName: "line.diagonal.arrow")
//                                    .rotationEffect(.init(degrees: 45))
//                            }
//                            .foregroundColor(.black)
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(RoundedRectangle(cornerRadius: 10).fill(.white))
//                            .shadow(radius: 5)
//                        }
//                        .padding(.top, 30)
//                        .disabled(loginModel.isLoading)
//                        
//                        // Divider with "or" in the middle
//                        HStack {
//                            VStack { Divider().background(Color.white) }
//                            Text("or")
//                                .foregroundColor(.white)
//                                .padding(.horizontal, 10)
//                            VStack { Divider().background(Color.white) }
//                        }
//                        .padding(.vertical, 40)
//                        
//                        // Google Sign-In
//                        Button(action: loginModel.googleSignIn) {
//                            HStack(spacing: 15) {
//                                Image("google_logo")
//                                    .resizable()
//                                    .frame(width: 20, height: 20)
//                                Text("Sign in with Google")
//                                    .fontWeight(.semibold)
//                            }
//                            .foregroundColor(.black)
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(RoundedRectangle(cornerRadius: 30).fill(Color.white))
//                            .shadow(radius: 5)
//                        }
//                        .disabled(loginModel.isLoading)
//                        
//                        // Apple Sign-In
//                        SignInWithAppleButton { request in
//                            loginModel.nonce = loginModel.randomNonceString()
//                            request.requestedScopes = [.email, .fullName]
//                            request.nonce = loginModel.sha256(loginModel.nonce)
//                        } onCompletion: { result in
//                            switch result {
//                            case .success(let user):
//                                if let credential = user.credential as? ASAuthorizationAppleIDCredential {
//                                    loginModel.appleAuthenticate(credential: credential)
//                                }
//                            case .failure(let error):
//                                loginModel.handleError(error)
//                            }
//                        }
//                        .frame(height: 55)
//                        .frame(maxWidth: .infinity)
//                        .clipShape(Capsule())
//                        .padding(.top, 10)
//                        .disabled(loginModel.isLoading)
//                        
//                        // Privacy Policy Text
//                        Text("By signing up, you agree to our [Privacy Policy](https://www.example.com/privacy-policy)")
//                            .font(.caption)
//                            .foregroundColor(.white)
//                            .accentColor(.orange)
//                            .multilineTextAlignment(.center)
//                            .padding(.top, 20)
//                    }
//                    .padding(.horizontal, 30)
//                    .padding(.vertical, 15)
//                }
//                .alert(loginModel.errorMessage, isPresented: $loginModel.showError) {
//                    Button("OK", role: .cancel) { }
//                }
//                .overlay {
//                    if loginModel.isLoading {
//                        ProgressView()
//                            .padding()
//                            .background(Color.white.opacity(0.8))
//                            .cornerRadius(10)
//                    }
//                }
//            }
//        }
//        .navigationViewStyle(.stack)
//    }
//}
//
//struct Login_Previews: PreviewProvider {
//    static var previews: some View {
//        Login()
//    }
//}



import SwiftUI

struct LoginView: View {
    @State private var mobileNO: String = ""
    @State private var otpCode: String = ""
    @State private var showOTPField: Bool = false
    @State private var isLoading: Bool = false
    @State private var showError: Bool = false
    @State private var errorMessage: String = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.gray.opacity(0.9).ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .center, spacing: 20) {
                        
                        // رقم الهاتف
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Phone Number")
                                .font(.caption)
                                .foregroundColor(.white)

                            HStack {
                                Image(systemName: "phone.fill")
                                    .foregroundColor(.gray)

                                TextField("+20 100 000 000", text: $mobileNO)
                                    .keyboardType(.phonePad)
                                    .disabled(showOTPField)
                                    .opacity(showOTPField ? 0.4 : 1)
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .background(Color.black)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                        }
                        .padding(.top, 20)

                        // كود التحقق
                        if showOTPField {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Code")
                                    .font(.caption)
                                    .foregroundColor(.white)

                                HStack {
                                    Image(systemName: "lock.fill")
                                        .foregroundColor(.gray)

                                    TextField("Code", text: $otpCode)
                                        .keyboardType(.numberPad)
                                        .foregroundColor(.white)
                                }
                                .padding()
                                .background(Color.black)
                                .cornerRadius(10)
                                .shadow(radius: 5)
                            }
                            .padding(.top, 5)

                            // زر تغيير الرقم
                            Button("Change") {
                                withAnimation {
                                    showOTPField = false
                                    otpCode = ""
                                }
                            }
                            .foregroundColor(.orange)
                            .padding(.top, 10)
                        }

                        // زر الحصول أو التحقق من الكود
                        Button(action: {
                            if showOTPField {
                                // تحقق وهمي
                                errorMessage = "Verification not enabled."
                                showError = true
                            } else {
                                // إظهار حقل الكود
                                showOTPField = true
                            }
                        }) {
                            HStack(spacing: 15) {
                                Text(showOTPField ? "Verify Code" : "Get Code")
                                    .fontWeight(.semibold)
                                Image(systemName: "line.diagonal.arrow")
                                    .rotationEffect(.init(degrees: 45))
                            }
                            .foregroundColor(.black)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(RoundedRectangle(cornerRadius: 10).fill(.white))
                            .shadow(radius: 5)
                        }
                        .padding(.top, 30)
                        .disabled(isLoading)

                        // Divider with "or"
                        HStack {
                            VStack { Divider().background(Color.white) }
                            Text("or")
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                            VStack { Divider().background(Color.white) }
                        }
                        .padding(.vertical, 40)

                        // زر تسجيل دخول جوجل (وهمي)
                        Button(action: {
                            errorMessage = "Google Sign-In not available"
                            showError = true
                        }) {
                            HStack(spacing: 15) {
                                Image(systemName: "globe") // Placeholder
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                Text("Sign in with Google")
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.black)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(RoundedRectangle(cornerRadius: 30).fill(Color.white))
                            .shadow(radius: 5)
                        }
                        .disabled(isLoading)

                        // زر تسجيل دخول Apple (وهمي)
                        Button(action: {
                            errorMessage = "Apple Sign-In not available"
                            showError = true
                        }) {
                            HStack {
                                Image(systemName: "applelogo")
                                    .foregroundColor(.white)
                                Text("Sign in with Apple")
                                    .foregroundColor(.white)
                            }
                            .frame(height: 55)
                            .frame(maxWidth: .infinity)
                            .background(Color.black)
                            .clipShape(Capsule())
                        }
                        .padding(.top, 10)
                        .disabled(isLoading)

                        // سياسة الخصوصية
                        Text("By signing up, you agree to our [Privacy Policy](https://www.example.com/privacy-policy)")
                            .font(.caption)
                            .foregroundColor(.white)
                            .accentColor(.orange)
                            .multilineTextAlignment(.center)
                            .padding(.top, 20)
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                }
                .alert(errorMessage, isPresented: $showError) {
                    Button("OK", role: .cancel) { }
                }

                if isLoading {
                    ProgressView()
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(10)
                }
            }
        }
        .navigationViewStyle(.stack)
    }
}

struct Login_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
