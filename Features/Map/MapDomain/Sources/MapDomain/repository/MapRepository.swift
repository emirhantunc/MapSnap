//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//


import Foundation

@available(iOS 17.0, *)
public protocol MapRepository {
    func fetchBookMarks() async throws -> [BookMark]
}
