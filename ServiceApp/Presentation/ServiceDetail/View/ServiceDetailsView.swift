//
//  ServiceDetailsView.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI
import ServicesSampleData
internal import _LocationEssentials

struct ServiceDetailsView: View {
    
    @StateObject var viewMdel: ServiceDetailsViewModel
    
    @StateObject private var locationManager = LocationManager()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                if let data = self.viewMdel.service {
                    MapView(coordinate: locationManager.coordinate)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 16)
                        )
                        .frame(height: 200)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.gray.opacity(0.5), style: StrokeStyle(lineWidth: 1))
                        )
                        .padding(.bottom, 16)
                    
                    HStack {
                        Text(data.title)
                            .font(Font(UIFont.systemFont(ofSize: 24, weight: .semibold)))
                        Spacer()
                        StatusBadgeView(status: data.status)
                    }
                    InfoView(icon: Icons.profile, text: "customer", subText: data.customerName)
                    InfoView(icon: Icons.doc, text: "Description", subText: data.description)
                    InfoView(icon: Icons.clock, text: "Schedule Time", subText: data.date)
                    InfoView(icon: Icons.location, text: "Location", subText: data.location)
                    InfoView(icon: Icons.note, text: "Service Notes", subText: data.serviceNotes)
                    Spacer()
                    
                } else {
                    Text("Service Details View")
                }
            }
            .padding()
            .navigationTitle(Text("Service Details"))
        }
    }
}

#Preview {
    if let data = SampleData.generateServices(count: 2).first {
        ServiceDetailsView(viewMdel: ServiceDetailsViewModel(service: data))
    }
}
