//
//  EnrouteApp.swift
//  Enroute
//
//  Created by Edidiong Ekong on 07/03/2023.
//

import SwiftUI

@main
struct EnrouteApp: App {
    let persistenceController = PersistenceController.shared
    let defaultAirport: Airport
    
    init() {
        defaultAirport = Airport.withICAO("KSFO", context: PersistenceController.shared.container.viewContext)
        defaultAirport.fetchIncomingFlights()
    }

    var body: some Scene {
        WindowGroup {
            FlightsEnrouteView(flightSearch: FlightSearch(destination:defaultAirport))                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
