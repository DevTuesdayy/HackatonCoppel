//
//  RegistroView.swift
//  Inicio
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import SwiftUI

struct RegistroView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Image(systemName: "square.and.pencil")
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.blue)

                Text("Registro")
                    .font(.title2.weight(.semibold))

                Text("Esta vista puede crecer despues con el mismo estilo simple.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Registro")
        }
    }
}

#Preview {
    RegistroView()
}
