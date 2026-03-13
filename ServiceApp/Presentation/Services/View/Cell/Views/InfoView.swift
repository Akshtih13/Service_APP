//
//  InfoView.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI

struct InfoView: View {
    var icon: String
    var text: String
    var subText: String = ""
    private let subTextColor: Color = .init(uiColor: .label).opacity(0.65)
    private let subtTextFont: UIFont = .systemFont(ofSize: 16, weight: .regular)
    
    private var font: UIFont {
        UIFont.systemFont(ofSize: subText.isEmpty ? 16 : 18, weight: subText.isEmpty ? .medium : .semibold)
    }
    
    private var textColor: Color {
        if subText.isEmpty  {
            return Color(uiColor: .label)
        } else {
            return Color(uiColor: .label).opacity(0.65)
        }
    }
    
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .top) {
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .tint(Color(UIColor.link))
                    .frame(width: subText.isEmpty ? 20 : 25, height: subText.isEmpty ? 20 : 30)
                    .padding(.vertical, 1)
                
                VStack(alignment: .leading) {
                    Text(text)
                        .font(Font(UIFont.systemFont(ofSize: subText.isEmpty ? 16 : 18, weight: subText.isEmpty ? .medium : .semibold)))
                        .foregroundColor(textColor)
                    if !subText.isEmpty {
                        Text(subText)
                            .font(Font(subtTextFont))
                            .foregroundColor(subTextColor)
                    }
                    
                }
            }
        }
    }
}
