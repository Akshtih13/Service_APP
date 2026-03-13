//
//  MapView.swift
//  ServiceApp
//
//  Created by akshith kumar on 12/03/26.
//

import SwiftUI
import MapKit
import ServicesSampleData

struct MapView: View {
        
    @State private var region: MKCoordinateRegion
    @State private var coordinate: CLLocationCoordinate2D
    
    init(coordinate: CLLocationCoordinate2D?) {
        let center = coordinate ?? CLLocationCoordinate2D(
            latitude: 12.9716,
            longitude: 77.5946
        )
        self.coordinate = center
        region = MKCoordinateRegion(
            center: center,
            latitudinalMeters: 1000,
            longitudinalMeters: 1000
        )
    }
        
    private struct PersonPin: Identifiable {
        let id = UUID()
        let coordinate: CLLocationCoordinate2D
    }

    private var annotations: [PersonPin] {
        [PersonPin(coordinate: coordinate)]
    }

    var body: some View {
        VStack {
            Map(coordinateRegion: $region, annotationItems: annotations) { item in
                MapAnnotation(coordinate: item.coordinate) {
                    Image(Icons.location)
                        .renderingMode(.template)
                        .resizable()
                        .foregroundColor(.black)
                        .frame(width: 30, height: 30)
                        .padding(5)
                        .background(
                            Circle()
                                .fill(.white)
                                .shadow(color: .gray.opacity(0.3), radius: 3, x: 0, y: 0)
                        )
                }
            }
            .ignoresSafeArea()
            
        }
    }
}

