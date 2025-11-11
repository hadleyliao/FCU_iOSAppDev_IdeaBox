//
//  Idea.swift
//  IdeaBox
//
//  Created by Harry Ng on 10/1/25.
//

import Foundation
import SwiftData

@Model
class Idea: Identifiable {
    var id: UUID = UUID()
    var title: String = ""
    var detail: String?
    var isCompleted: Bool = false
    var sortOrder: Int

    init(
        // control + m 鍵 可以格式化換行
        id: UUID = UUID(),
        title: String,
        detail: String? = nil,
        isCompleted: Bool = false,
        sortOrder: Int = 0
    ) {
        self.id = id
        self.title = title
        self.detail = detail
        self.isCompleted = isCompleted
        self.sortOrder = sortOrder
    }
}
