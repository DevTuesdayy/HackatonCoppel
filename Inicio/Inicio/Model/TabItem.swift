//
//  TabItem.swift
//  Inicio
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import Foundation

enum TabItem: String, CaseIterable, Hashable {
    case inicio
    case jardin
    case registro
    case motivo
    case ajustes

    var title: String {
        switch self {
        case .inicio:
            "Inicio"
        case .jardin:
            "Jardin"
        case .registro:
            "Registro"
        case .motivo:
            "Motivo"
        case .ajustes:
            "Ajustes"
        }
    }

    var symbol: String {
        switch self {
        case .inicio:
            "house"
        case .jardin:
            "leaf.arrow.circlepath"
        case .registro:
            "plus.circle"
        case .motivo:
            "heart"
        case .ajustes:
            "gearshape"
        }
    }
}
