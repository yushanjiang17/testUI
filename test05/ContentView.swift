//
//  ContentView.swift
//  test05
//
//  Created by Sabrina Jiang on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isSignedIn") private var isSignedIn: Bool = false
    
    var body: some View {
        Group {
            if isSignedIn {
                TabView {
                    HomeView()
                        .tabItem {
                            Label("Home", systemImage: "house")
                        }
                    
                    ExploreView()
                        .tabItem {
                            Label("Explore", systemImage: "magnifyingglass")
                        }
                    
                    ProfileView()
                        .tabItem {
                            Label("Profile", systemImage: "person.circle")
                        }
                }
            } else {
                NavigationStack {
                    SignInView()
                }
            }
        }
        .animation(.easeInOut, value: isSignedIn)
    }
}

// MARK: - Sign In View
struct SignInView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String = ""
    
    @AppStorage("isSignedIn") private var isSignedIn: Bool = false
    @AppStorage("username") private var username: String = ""
    @AppStorage("registeredEmail") private var registeredEmail: String = ""
    @AppStorage("registeredPassword") private var registeredPassword: String = ""
    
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
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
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
            
            NavigationLink("Don’t have an account? Sign Up"){
                SignUpView()
            }
        }
        .padding()
    }
}

// MARK: - Home
struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("")
                    .font(.largeTitle)
                
                NavigationLink("Go to Home Details") {
                    HomeDetailView()
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Home")
        }
    }
}

struct HomeDetailView: View {
    var body: some View {
        VStack {
            Text("")
                .font(.title)
        }
        .navigationTitle("Home Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Explore
struct ExploreView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("")
                    .font(.largeTitle)
                
                NavigationLink("Go to Explore Details") {
                    ExploreDetailView()
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Explore")
        }
    }
}

struct ExploreDetailView: View {
    var body: some View {
        VStack {
            Text("")
                .font(.title)
        }
        .navigationTitle("Explore Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Profile
struct ProfileView: View {
    @AppStorage("isSignedIn") private var isSignedIn: Bool = false
    @AppStorage("username") private var username: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("")
                    .font(.largeTitle)
                
                Text("Signed in as: \(username)")
                
                NavigationLink("Go to Profile Details") {
                    ProfileDetailView()
                }
                .buttonStyle(.borderedProminent)
                
                Button("Log Out") {
                    isSignedIn = false
                    username = ""
                }
                .foregroundColor(.red)
            }
            .navigationTitle("Profile")
        }
    }
}

struct ProfileDetailView: View {
    var body: some View {
        VStack {
            Text("")
                .font(.title)
        }
        .navigationTitle("Profile Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}

