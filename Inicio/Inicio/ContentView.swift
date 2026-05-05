//
//  ContentView.swift
//  Inicio
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: TabItem = .jardin

    var body: some View {
        TabView(selection: $selectedTab) {
            InicioView()
                .tag(TabItem.inicio)
                .tabItem {
                    Label(TabItem.inicio.title, systemImage: TabItem.inicio.symbol)
                }

            JardinView()
                .tag(TabItem.jardin)
                .tabItem {
                    Label(TabItem.jardin.title, systemImage: TabItem.jardin.symbol)
                }

            RegistroView()
                .tag(TabItem.registro)
                .tabItem {
                    Label(TabItem.registro.title, systemImage: TabItem.registro.symbol)
                }

            PlaceholderView(title: "Motivo", symbol: "heart")
                .tag(TabItem.motivo)
                .tabItem {
                    Label(TabItem.motivo.title, systemImage: TabItem.motivo.symbol)
                }

            PlaceholderView(title: "Ajustes", symbol: "gearshape")
                .tag(TabItem.ajustes)
                .tabItem {
                    Label(TabItem.ajustes.title, systemImage: TabItem.ajustes.symbol)
                }
        }
        .tint(Color(red: 0.25, green: 0.45, blue: 0.82))
    }
}

private struct PlaceholderView: View {
    let title: String
    let symbol: String

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.blue)

                Text(title)
                    .font(.title2.weight(.semibold))

                Text("Esta vista puede crecer despues con el mismo estilo simple.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle(title)
        }
    }
}

#Preview {
    ContentView()
}
