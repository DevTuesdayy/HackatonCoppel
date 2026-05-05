//
//  TabItem.swift
//  
//
//  Created by Emanuel Altuzar on 05/05/26.
//

    import SwiftUI

    struct TabItem: Identifiable {
        let id = UUID()
        let title: String
        let icon: String
        let view: AnyView // Usamos AnyView para permitir cualquier tipo de vista
    }
