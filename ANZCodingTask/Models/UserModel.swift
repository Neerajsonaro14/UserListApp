//
//  UserModel.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation

struct UserModel: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let company: String
    let username: String
    let email: String
    let address: String
    let zip: String
    let state: String
    let country: String
    let phone: String
    let photo: String

    var photoURL: URL? {
        URL(string: photo)
    }

    // Memberwise initializer for easy test creation
    init(
        id: Int,
        name: String,
        company: String,
        username: String,
        email: String,
        address: String,
        zip: String,
        state: String,
        country: String,
        phone: String,
        photo: String
    ) {
        self.id = id
        self.name = name
        self.company = company
        self.username = username
        self.email = email
        self.address = address
        self.zip = zip
        self.state = state
        self.country = country
        self.phone = phone
        self.photo = photo
    }

    // Custom decoding with safe defaults
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        id       = container.decodeSafely(Int.self, forKey: .id, defaultValue: -1)
        name     = container.decodeSafely(String.self, forKey: .name, defaultValue: "Unknown")
        company  = container.decodeSafely(String.self, forKey: .company, defaultValue: "Unknown")
        username = container.decodeSafely(String.self, forKey: .username, defaultValue: "Unknown")
        email    = container.decodeSafely(String.self, forKey: .email, defaultValue: "Unknown")
        address  = container.decodeSafely(String.self, forKey: .address, defaultValue: "Unknown")
        zip      = container.decodeSafely(String.self, forKey: .zip, defaultValue: "Unknown")
        state    = container.decodeSafely(String.self, forKey: .state, defaultValue: "Unknown")
        country  = container.decodeSafely(String.self, forKey: .country, defaultValue: "Unknown")
        phone    = container.decodeSafely(String.self, forKey: .phone, defaultValue: "Unknown")
        photo    = container.decodeSafely(String.self, forKey: .photo, defaultValue: "")
    }

    private enum CodingKeys: String, CodingKey {
        case id, name, company, username, email, address, zip, state, country, phone, photo
    }
}

// MARK: - Safe Decoding Extension
extension KeyedDecodingContainer {
    func decodeSafely<T: Decodable>(_ type: T.Type, forKey key: Key, defaultValue: T) -> T {
        (try? decode(type, forKey: key)) ?? defaultValue
    }
}


