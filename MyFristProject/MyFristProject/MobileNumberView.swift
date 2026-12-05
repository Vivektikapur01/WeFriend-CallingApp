//
//  MobileNumberView.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 21/10/26.
//


import SwiftUI

struct MobileNumberView: View {
    @State private var mobileNo = ""
    @StateObject private var viewModel = MobileNumberViewModel()
    var onGetOtp: (String) -> Void = { _ in }
    var body: some View {
        VStack(alignment: .leading) {
            Text("Mobile Number")
                .padding(.horizontal)

            HStack {
                Text("+91")
                    .foregroundStyle(.orange)
                TextField("", text: $mobileNo)
                    .keyboardType(.numberPad)
                    .onChange(of: mobileNo) { _, newValue in
                        let digits = newValue.filter {
                            $0.isNumber
                        }

                        mobileNo = String(digits.prefix(10))
                        viewModel.showError = false
                    }
            }
            .frame(width: 353, height: 60)
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .padding()

            if viewModel.showError {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.horizontal)
            }
            Text("We keep your number 100% safe. It's never shared.")
                .font(.subheadline)
                .foregroundColor(.green)
                .padding(.horizontal)

            Button {
                if mobileNo.isEmpty {
                    viewModel.errorMessage = "Please enter mobile number"
                    viewModel.showError = true

                } else if mobileNo.count != 10 {
                    viewModel.errorMessage = "Mobile number must be 10 digits"
                    viewModel.showError = true
                } else {
                    Task {
                        await viewModel.sendOTP(mobile: mobileNo)
                    }
                }
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.black)

                } else {
                    Text("Get OTP")
                        .foregroundStyle(.black)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(
                mobileNo.count == 10
                ? .yellow
                : .yellow.opacity(0.4)
            )
            .cornerRadius(24)
            .padding(.horizontal, 50)
            .padding()
            .disabled(viewModel.isLoading)

            Text("By providing I accept The")
                .font(.subheadline)
                .foregroundColor(.gray)
                .padding(.horizontal)

            Text("Community guideline & Terms of Use")
                .bold()
                .padding(.top, 4)
                .padding(.horizontal)
        }
        .onChange(of: viewModel.isOtpSent) { _, success in

            if success {
                onGetOtp(mobileNo)
            }
        }
    }
}
#Preview {
    MobileNumberView()
}
