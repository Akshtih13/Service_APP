//
//  ServiceListItem.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI
import ServicesSampleData

struct ServiceListItem: View {
    
    var model: Service
    
    var body: some View {
        
        VStack(alignment: .leading) {
            HStack {
                Text(model.title)
                    .font(Font(UIFont.systemFont(ofSize: 20, weight: .semibold)))
                Spacer()
                Circle()
                    .fill(model.priority.color)
                    .frame(width: 5, height: 5)
            }
            InfoView(icon: "profile_ic", text: model.customerName)
            InfoView(icon: "document_ic", text: model.description)
            HStack {
                StatusBadgeView(status: model.status)
                Spacer()
                Text(model.date)
                    .font(Font(UIFont.systemFont(ofSize: 14, weight: .regular)))
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.5), style: StrokeStyle(lineWidth: 1))
        }
        
    }
}

#Preview {
    if let data = SampleData.generateServices(count: 2).first {
        ServiceListItem(model: data)
    }
}
