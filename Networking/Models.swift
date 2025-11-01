//
//  Models.swift
//  Networking
//
//  Created by Jr . on 10/21/25.
//

import Foundation

public struct Post: Codable, Identifiable, Hashable {
    public var userId: Int
    public var id: Int
    public var title: String
    public var body: String
}
