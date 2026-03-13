//
//  StatusBadgeView.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI
import ServicesSampleData

struct StatusBadgeView: View {
    var status: ServiceStatus
    let font: UIFont = .systemFont(ofSize: 14, weight: .regular)
    var body: some View {
        HStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(status.boxColor)
                .frame(width: 15, height: 15)
            Text(status.rawValue)
                .font(Font(font))
                .foregroundColor(status.textColor)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .stroke(status.boxColor, style: StrokeStyle(lineWidth: 1))
                .background(Capsule().fill(status.bgcolor))
        )
    }
}
