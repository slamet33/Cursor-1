//
//  Cursor_1App.swift
//  Cursor#1
//
//  Created by Slamet on 10/08/25.
//

import SwiftUI
import SwiftData
#if canImport(netfox)
import netfox
#endif

@main
struct Cursor_1App: App {
    init() {
        #if DEBUG
        #if canImport(netfox)
        NFX.sharedInstance().start()
        #endif
        #endif
    }
    var body: some Scene {
        WindowGroup {
            AuthContainerView()
                .modelContainer(for: [StoredCredentials.self])
        }
    }
}
