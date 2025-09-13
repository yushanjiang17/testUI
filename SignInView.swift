//
//  SignInView.swift
//  test05
//
//  Created by Sabrina Jiang on 9/11/25.
//
import SwiftUI

struct SignInForm: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String = ""
    
    @AppStorage("registeredEmail") private var registeredEmail: String = ""
    @AppStorage("registeredPassword") private var registeredPassword: String = ""
    @AppStorage("isSignedIn") private var isSignedIn: Bool = false
    @AppStorage("username") private var username: String = ""
    
    private var isFormValid: Bool {
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Sign In")
                .font(.largeTitle)
                .bold()

            TextField("Email", text: $email)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)

            SecureField("Password", text: $password)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)

            Button("Sign In") {
                            if email == registeredEmail && password == registeredPassword {
                                username = email
                                isSignedIn = true
                            } else {
                                errorMessage = "Invalid email or password"
                            }
                        }
            .disabled(!isFormValid)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isFormValid ? Color.blue : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            NavigationLink("Don’t have an account? Sign Up", destination: SignUpView())
        }
        .padding()
    }
}

#Preview {
    SignInForm()
}
