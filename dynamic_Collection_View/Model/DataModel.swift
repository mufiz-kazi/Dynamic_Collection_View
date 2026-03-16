//
//  DataModel.swift
//  dynamic_Collection_View
//
//  Created by Mufiz  on 20/02/26.
//

import Foundation

// MARK: - WelcomeElement
struct WelcomeElement: Codable {
    let userID, id: Int
    let title, body: String

    enum CodingKeys: String, CodingKey {
        case userID = "userId"
        case id, title, body
    }
}

typealias Welcome = [WelcomeElement]
