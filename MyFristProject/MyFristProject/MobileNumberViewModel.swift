//
//  OTPViewModel.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 29/11/26.
//


import Foundation
import Combine

@MainActor
struct OTPVerificationResponse: Codable {
    let status: Bool
    let message: String
}
class MobileNumberViewModel: ObservableObject {

    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var showError = false
    @Published var isOtpSent = false
    // New properties
    @Published var isVerifying = false
    @Published var isOtpVerified = false
    private let apiService = APIService()
    // Existing Send OTP function
    func sendOTP(mobile: String) async {
        isLoading = true
        showError = false
        defer {
            isLoading = false
        }
        do {
            let data = try await apiService.sendOTP(
                mobile: mobile)
            print("OTP Result:",
                String(data: data, encoding: .utf8) ?? "")
            isOtpSent = true
        } catch {
            errorMessage = error.localizedDescription
            showError = true
            print("API Error:", error)
        }
    }
    func verifyOTP(mobile: String, otp: String) async {
        isVerifying = true
        showError = false
        isOtpVerified = false
        defer {
            isVerifying = false
        }
        do {
            let data = try await apiService.verifyOTP(
                mobile: mobile,
                otp: otp)
            // Decode JSON response
            let result = try JSONDecoder().decode(
                OTPVerificationResponse.self,
                from: data
            )
            print("OTP Status:", result.status)
            print("OTP Message:", result.message)

            // Check backend status
            if result.status == true {
                isOtpVerified = true
                print("OTP Verified Successfully")
            } else {
                isOtpVerified = false
                errorMessage = result.message
                showError = true
                print("Invalid OTP:", result.message)
            }
        } catch {
            isOtpVerified = false
            errorMessage = error.localizedDescription
            showError = true
            print("OTP Verification Error:", error)
        }
    }
}
