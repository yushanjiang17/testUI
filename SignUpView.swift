//
//  SignUpView.swift
//  test05
//
//  Created by Sabrina Jiang on 9/11/25.
//

import SwiftUI

struct SignUpView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var errorMessage: String = ""
    
    @AppStorage("registeredEmail") private var registeredEmail: String = ""
    @AppStorage("registeredPassword") private var registeredPassword: String = ""
    @AppStorage("isSignedIn") private var isSignedIn: Bool = false
    @AppStorage("username") private var username: String = ""
    
    private var isFormValid: Bool {
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.trimmingCharacters(in: .whitespaces).isEmpty &&
        !confirmPassword.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Sign Up")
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
            
            SecureField("Confirm Password", text: $confirmPassword)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
            Button("Create Account") {
                if password != confirmPassword {
                    errorMessage = "Passwords do not match"
                } else if !email.isEmpty && !password.isEmpty {
                    registeredEmail = email
                    registeredPassword = password
                    username = email
                    isSignedIn = true   // auto login
                } else {
                    errorMessage = "Please enter a valid email and password"
                }
            }
            .disabled(!isFormValid)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isFormValid ? Color.green : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
    }
}

#Preview {
    SignUpView()
}

