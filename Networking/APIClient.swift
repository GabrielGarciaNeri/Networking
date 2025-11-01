//
//  APIClient.swift
//  Networking
//
//  Created by Jr . on 10/21/25.
//

import Foundation

struct APIClient {
    var baseURL: URL = URL(string: "https://jsonplaceholder.typicode.com")!
    
    func fetchPosts(userId: Int?) async throws -> [Post] {
        var components = URLComponents(url: baseURL.appendingPathComponent("posts"), resolvingAgainstBaseURL: false)!
        if let userId = userId {
            components.queryItems = [URLQueryItem(name:"userId", value: String(userId))]
        }
        // https://jsonplaceholder.typicode.com/posts?userId=1
        let url = components.url!
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data,response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([Post].self, from: data)
    }
}
