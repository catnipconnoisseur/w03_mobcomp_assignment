//
// ContentView.swift
// W03_classassignment
//
// Created by student on 25/09/25.
//

import SwiftUI
import PhotosUI

struct RootView: View {
    @AppStorage("userName") var username: String = ""
    @AppStorage("profileImageData") var profileImageData: Data = Data()
    
    var body: some View {
        if username.isEmpty {
            OnboardingView()
        } else {
            MainTabView()
        }
    }
}

struct OnboardingView: View {
    @AppStorage("userName") var username: String = ""
    @State private var inputName: String = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "person.crop.circle.badge.plus")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.blue)
            
            Text("Welcome!")
                .font(.largeTitle).bold()
            
            TextField("Enter your name", text: $inputName)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 40)
            
            Button(action: {
                if !inputName.isEmpty {
                    username = inputName
                }
            }) {
                Text("Continue")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(12)
                    .padding(.horizontal, 40)
            }
            Spacer()
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            Text("Activity")
                .font(.largeTitle)
                .tabItem {
                    Label("Activity", systemImage: "bolt.fill")
                }
            Text("Stats")
                .font(.largeTitle)
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
    }
}

struct DashboardView: View {
    @AppStorage("userName") var username: String = ""
    @AppStorage("profileImageData") var profileImageData: Data = Data()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Good Morning,")
                                .font(.headline)
                                .foregroundColor(.gray)
                            Text(username)
                                .font(.title)
                                .fontWeight(.bold)
                        }
                        Spacer()
                        if let uiImage = UIImage(data: profileImageData), !profileImageData.isEmpty {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                        } else {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.pink)
                        }
                    }
                    .padding(.horizontal)
                    
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray6))
                        .frame(height: 45)
                        .overlay(
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                Text("Search")
                                    .foregroundColor(.gray)
                                Spacer()
                            }
                                .padding(.horizontal)
                        )
                        .padding(.horizontal)
                    
                    VStack(alignment: .center) {
                        Text("Today's Goal")
                            .font(.title)
                            .bold()
                            .foregroundColor(.white)
                            .padding()
                        
                        HStack(spacing: 15) {
                            GoalCard(
                                title: "4 Miles",
                                subtitle: "@Thames Route",
                                icon: "figure.run",
                                gradient: [Color.purple, Color.red]
                            )
                            GoalCard(
                                title: "2 Miles",
                                subtitle: "@River Lea",
                                icon: "figure.rower",
                                gradient: [Color.pink, Color.orange]
                            )
                        }
                        Spacer()
                    }
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.blue, .purple, .pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .cornerRadius(20)
                    )
                    .padding(.horizontal)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        StatCard(title: "Heart Rate", value: "68 Bpm", icon: "heart.fill", color: .purple)
                        StatCard(title: "Calories", value: "0 Kcal", icon: "flame.fill", color: .orange)
                        StatCard(title: "Weight", value: "73 Kg", icon: "scalemass", color: .green)
                        StatCard(title: "Sleep", value: "6.2 Hr", icon: "moon.zzz.fill", color: .blue)
                        StatCard(title: "Empty", value: "--", icon: "plus.circle", color: .gray)
                        StatCard(title: "Empty", value: "--", icon: "plus.circle", color: .gray)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
                .padding(.top)
            }
            .navigationBarHidden(true)
        }
    }
}

struct GoalCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let gradient: [Color]
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundColor(.white)
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, minHeight: 120)
        .background(
            LinearGradient(
                gradient: Gradient(colors: gradient),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .cornerRadius(15)
        )
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(10)
                    .background(color)
                    .cornerRadius(10)
                
                Spacer()
            }
            
            VStack(alignment: .leading) {
                Text(value)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 110)
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
    }
}

struct SettingsView: View {
    @AppStorage("userName") var username: String = ""
    @AppStorage("profileImageData") var profileImageData: Data = Data()
    @State private var inputName: String = ""
    @State private var selectedPhoto: PhotosPickerItem? = nil
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Settings")
                    .font(.largeTitle).bold()
                    .padding(.top, 20)
                    .padding(.horizontal)
                
                Text("Change your display name")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal)
                
                TextField("Enter your name", text: $inputName)
                    .onAppear { inputName = username }
                    .onChange(of: inputName) {
                        username = inputName
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .padding(.horizontal)
                
                Text("Change your profile picture")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal)
                
                PhotosPicker(selection: $selectedPhoto, matching: .images) {
                    HStack {
                        if let uiImage = UIImage(data: profileImageData), !profileImageData.isEmpty {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                        } else {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.blue)
                        }
                        Text("Choose from Gallery")
                            .foregroundColor(.blue)
                    }
                    .padding(.horizontal)
                }
                .onChange(of: selectedPhoto) { _, newValue in
                    if let newValue {
                        Task {
                            if let data = try? await newValue.loadTransferable(type: Data.self) {
                                profileImageData = data
                            }
                        }
                    }
                }
                
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    RootView()
}
