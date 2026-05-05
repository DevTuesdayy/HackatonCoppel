//
//  SlideBar.swift
//  
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import SwiftUI

struct SlideBar: View {
    
    let items: [TabItem]
    @State private var selection = 0
    
    var body: some View {
        TabView{
            InicioView()
                .tabItem({
                    items[0]
                }
        }
    }
}

