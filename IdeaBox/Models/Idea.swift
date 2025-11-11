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
    var id: UUID
    var title: String
    var detail: String
    var isCompleted: Bool
    var sortOrder: Int

    init(
        // control + m 鍵 可以格式化換行
        id: UUID = UUID(),
        title: String,
        detail: String = "",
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
