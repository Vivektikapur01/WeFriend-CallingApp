//
//  APIService.swift
//  MyFristProject
//
//  Created by Rupesh Mishra on 30/11/26.
//

import Foundation

class APIService {

    // Existing Send OTP API
    func sendOTP(mobile: String) async throws -> Data {

        guard let url = URL(
            string: "https://qa.api.wefrnd.com/user/login/v1"
        ) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.setValue(
            "2.6",
            forHTTPHeaderField: "X-App-Version"
        )

        let body: [String: String] = [
            "mobile": mobile
        ]

        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )

        let (data, response) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("Send OTP Status:", httpResponse.statusCode)
        print("Send OTP Response:", String(
            data: data,
            encoding: .utf8
        ) ?? "")

        guard (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return data
    }

    //  OTP Verification API
    func verifyOTP(mobile: String, otp: String) async throws -> Data {

        guard let url = URL(
            string: "https://qa.api.wefrnd.com/user/otp/v1"
        ) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)

        request.httpMethod = "POST"

        request.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.setValue(
            "2.6",
            forHTTPHeaderField: "X-App-Version"
        )

        let body: [String: String] = [
            "mobile": mobile,
            "otp": otp
        ]

        request.httpBody = try JSONSerialization.data(
            withJSONObject: body
        )

        let (data, response) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("Verify OTP Status:", httpResponse.statusCode)

        let jsonString = String(
            data: data,
            encoding: .utf8
        ) ?? ""

        print("Verify OTP Response:", jsonString)

        guard (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return data
    }
}

