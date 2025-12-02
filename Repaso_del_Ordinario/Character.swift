//
//  Character.swift
//  Repaso_del_Ordinario
//
//  Created by Zurisabdai Núñez Velázquez on 01/12/25.
//

import Foundation

struct Response: Codable {
    let content: [DemonSlayer]
}

struct DemonSlayer: Codable, Identifiable {
    let id: Int
    let name: String
    let age: Int?
    let race: String?
    let quote: String?
    let img: String
}
