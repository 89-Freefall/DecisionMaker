//
//  ContentView.swift
//  DecisionMaker
//
//  Created by William Adam Wickham on 3/8/26.
//

import SwiftUI

// Custom Button Modifier
struct StyledButton: ViewModifier {
    var color: Color
    func body(content: Content) -> some View {
        content
            .padding()
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

extension View {
    func styledButton(color: Color) -> some View {
        self.modifier(StyledButton(color: color))
    }
}

// Main ContentView
struct ContentView: View {
    
    @State private var decision = "Press the button"
    @AppStorage("lastChoices") private var userChoices = ""
    @State private var animate = false
    @FocusState private var textFieldFocused: Bool
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Color.yellow.opacity(0.4), Color.purple.opacity(0.4)],
                startPoint: .top,
                endPoint: .bottom
            )
            .edgesIgnoringSafeArea(.all)
            
            VStack {
                // Top Title
                Text("Decision Maker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                // Subtitle under title
                Text("Let the app choose for you!")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer()
                
                // Centered decision + input
                VStack(spacing: 20) {
                    // Decision result
                    Text(decision)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                        .scaleEffect(animate ? 1.2 : 1)
                        .animation(.easeInOut(duration: 0.3), value: animate)
                    
                    // Preset choices button
                    Button("Use Preset Choices") {
                        userChoices = "Yes, No, Maybe, Definitely"
                        textFieldFocused = false
                    }
                    .styledButton(color: .green)
                    
                    // Centered TextField
                    TextField("Enter choices separated by commas", text: $userChoices)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal, 40)
                        .focused($textFieldFocused)
                }
                
                Spacer()
                
                // Buttons side by side at the bottom
                HStack(spacing: 20) {
                    Button("Decide for me") {
                        textFieldFocused = false
                        
                        let answers = userChoices
                            .split(separator: ",")
                            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                            .filter { !$0.isEmpty }
                        
                        if let randomChoice = answers.randomElement() {
                            decision = randomChoice
                        } else {
                            decision = "Enter some choices first"
                        }
                        
                        // Animate result
                        animate = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                            animate = false
                        }
                    }
                    .styledButton(color: .blue)
                    
                    Button("Clear") {
                        userChoices = ""
                        decision = "Press the button"
                        textFieldFocused = false
                    }
                    .styledButton(color: .red)
                }
                .padding(.bottom, 30)
            }
            .padding(.top, 50)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
