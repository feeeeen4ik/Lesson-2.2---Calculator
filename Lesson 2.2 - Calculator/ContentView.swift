//
//  ContentView.swift
//  Lesson 2 - Calculator
//
//  Created by Феликс on 15.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State var firstNumber: String = ""
    @State var secondNumber: String = ""
    @State var result: String = "Simple Calculator"
    
    var body: some View {
        VStack {
            Text(result)
                .font(.largeTitle)
                .bold()
                .foregroundStyle(Color.blue)
            
            TextField("Enter first number", text: $firstNumber)
                .padding(6)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.blue, lineWidth: 1)
                )
            
            TextField("Enter second number", text: $secondNumber)
                .padding(6)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.blue, lineWidth: 1)
                )
                .padding(.bottom, 15)
            
            HStack {
                Button("+") {
                    let num1 = Int(firstNumber) ?? 0
                    let num2 = Int(secondNumber) ?? 0
                    result = "\(num1 + num2)"
                }
                .frame(maxWidth: .infinity, minHeight: 48)
                .foregroundStyle(Color.white)
                .background(Color.indigo)
                .cornerRadius(12)
                
                Button("-"){
                    let num1 = Int(firstNumber) ?? 0
                    let num2 = Int(secondNumber) ?? 0
                    result = "\(num1 - num2)"
                }
                .frame(maxWidth: .infinity, minHeight: 48)
                .foregroundStyle(Color.white)
                .background(Color.indigo)
                .cornerRadius(12)
                
            }
            
            HStack {
                Button("*") {
                    let num1 = Int(firstNumber) ?? 0
                    let num2 = Int(secondNumber) ?? 0
                    result = "\(num1 * num2)"
                }
                .frame(maxWidth: .infinity, minHeight: 48)
                .foregroundStyle(Color.white)
                .background(Color.indigo)
                .cornerRadius(12)
                
                Button("/") {
                    let num1 = Int(firstNumber) ?? 0
                    let num2 = Int(secondNumber) ?? 0
                    if num2 == 0 {
                        result = "Error"
                        return
                    }
                    result = "\(num1 / num2)"
                }
                .frame(maxWidth: .infinity, minHeight: 48)
                .foregroundStyle(Color.white)
                .background(Color.indigo)
                .cornerRadius(12)
            }
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
