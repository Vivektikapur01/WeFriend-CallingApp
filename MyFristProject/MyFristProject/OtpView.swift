//
//  SubmitOtpView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 22/10/26.
//

import SwiftUI

struct OtpView: View {

    @Binding var isSelected: Bool

    @StateObject private var viewModel = MobileNumberViewModel()

    @State private var otpText: [String] = Array(
        repeating: "",
        count: 6
    )

    @FocusState private var focusedField: Int?

    @State private var timeRemaining = 9

    var mobileNo: String

    // Combine all 6 OTP digits
    private var enteredOTP: String {
        otpText.joined()
    }

    var body: some View {
        VStack {
            // MARK: - Header
            VStack(alignment: .leading) {
                Text("Auto detecting OTP")
                    .font(.title2)
                    .foregroundStyle(.gray)
                    .padding(.horizontal)
                HStack {
                    Text(mobileNo)
                    Spacer()
                    Button(action: {
                        // Change Number action
                    }) {
                        Text("Change No.")
                            .font(.title3)
                            .foregroundStyle(.orange)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.top)

            // MARK: - OTP TextFields

            HStack(spacing: 10) {

                ForEach(0..<6, id: \.self) { index in

                    TextField("", text: $otpText[index])

                        .frame(width: 44, height: 43)

                        .background(
                            Color.gray.opacity(0.3)
                        )

                        .cornerRadius(12)

                        .multilineTextAlignment(.center)

                        .keyboardType(.numberPad)

                        .focused(
                            $focusedField,
                            equals: index
                        )

                        .onChange(of: otpText[index]) {
                            oldValue, newValue in

                            // Only numbers allowed
                            let digits = String(
                                newValue.filter { $0.isNumber }.suffix(1)
                            )

                            if otpText[index] != digits {
                                otpText[index] = digits
                                return
                            }

                            // Move to next field
                            if !digits.isEmpty && index < 5 {
                                focusedField = index + 1
                            }

                            // Move to previous field on delete
                            if digits.isEmpty &&
                                !oldValue.isEmpty &&
                                index > 0 {

                                focusedField = index - 1
                            }
                        }
                }
            }
            .padding(.top, 30)

            // MARK: - Buttons

            HStack(spacing: 12) {
                
                // Resend Button
                
                Button(action: {
                    
                    // Resend OTP API will be added here
                    
                }) {
                    Text(
                        "Resend in (00:\(String(format: "%02d", timeRemaining)))"
                    )
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.orange)
                    .padding(.vertical, 20)
                    .frame(maxWidth: .infinity)
                    .overlay(
                        
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                Color.orange.opacity(0.5),
                                lineWidth: 1
                            )
                    )
                }
               
                Button(action: {
                    Task {
                        await viewModel.verifyOTP(
                            mobile: mobileNo,
                            otp: enteredOTP
                        )
                        print(
                            "navigation status:",
                            viewModel.isOtpVerified
                        )
                        
                        if viewModel.isOtpVerified {
                            isSelected = true
                        }
                    }
                    
                }) {
                    
                    if viewModel.isVerifying {
                        
                        ProgressView()
                        
                    } else {
                        
                        Text("Submit")
                            .font(.subheadline)
                            .foregroundStyle(.black)
                    }
                }
                .padding(.vertical, 20)
                .frame(maxWidth: .infinity)
                .background(Color.yellow.opacity(0.4))
                .cornerRadius(20)
                .disabled(
                    enteredOTP.count != 6 ||
                    viewModel.isVerifying
                )
            }
            .padding()
                
            // MARK: - Terms and Conditions

            VStack(alignment: .leading) {

                Text("By providing I accept the")
                    .font(.subheadline)
                    .foregroundStyle(.gray)

                Text("Community guidelines & Terms of Use")
            }
            .padding()

            Spacer()
        }

        // MARK: - Error Alert

        .alert(
            "OTP Verification",
            isPresented: $viewModel.showError
        ) {

            Button("OK", role: .cancel) { }

        } message: {

            Text(viewModel.errorMessage)
        }
    }
}

#Preview {

    OtpView(
        isSelected: .constant(false),
        mobileNo: "9876543210"
    )
}
