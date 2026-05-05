//
//  InicioView.swift
//  Inicio
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import SwiftUI

struct InicioView: View {
    private let quickActions = [
        QuickAction(title: "Llegada", symbol: "rectangle.and.text.magnifyingglass", tint: Color(red: 0.42, green: 0.78, blue: 0.52)),
        QuickAction(title: "Salida", symbol: "rectangle.portrait.and.arrow.right", tint: Color(red: 0.97, green: 0.60, blue: 0.26))
    ]

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            background

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    alertCard
                    summaryCard
                    quickCheckInSection
                    motiveCard
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 48)
            }

            voiceButton
                .padding(.trailing, 22)
                .padding(.bottom, 26)
        }
    }
}

private extension InicioView {
    var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.96, green: 0.97, blue: 0.99),
                Color(red: 0.99, green: 0.99, blue: 1.00)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(Color(red: 0.85, green: 0.90, blue: 0.98).opacity(0.28))
                .frame(width: 240, height: 240)
                .blur(radius: 32)
                .offset(x: 86, y: -56)
        }
        .ignoresSafeArea()
    }

    var header: some View {
        HStack {
            Label("100% Privado en tu dispositivo", systemImage: "lock.shield")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(Color(red: 0.27, green: 0.44, blue: 0.73))
                .padding(.horizontal, 12)
                .frame(height: 30)
                .glassEffect(.regular.tint(.white).interactive(), in: .capsule)

            Spacer()

            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.96, green: 0.79, blue: 0.69),
                            Color(red: 0.45, green: 0.29, blue: 0.20)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: 40, height: 40)
                .overlay(
                    Circle()
                        .stroke(.white.opacity(0.75), lineWidth: 2)
                )
                .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
        }
    }

    var alertCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: "sparkles")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(red: 0.98, green: 0.83, blue: 0.27))
                    .frame(width: 42, height: 42)
                    .background(Circle().fill(.white.opacity(0.12)))

                VStack(alignment: .leading, spacing: 10) {
                    Text("¡Algo esta cambiando, Elena!")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .minimumScaleFactor(0.75)

                    Text("He notado que tus niveles de energia han bajado esta semana. Toma un respiro.")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.84))
                        .lineSpacing(2)
                }
            }

            Button {
            } label: {
                HStack(spacing: 8) {
                    Text("Ver tu Voz Ancla")
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color(red: 0.17, green: 0.32, blue: 0.58))
                .padding(.horizontal, 18)
                .frame(height: 42)
                .background(
                    Capsule()
                        .fill(Color(red: 0.99, green: 0.83, blue: 0.26))
                )
            }
            .buttonStyle(.plain)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.20, green: 0.41, blue: 0.71),
                            Color(red: 0.18, green: 0.34, blue: 0.63)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color(red: 0.14, green: 0.28, blue: 0.50).opacity(0.18), radius: 22, y: 10)
        )
    }

    var summaryCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("TU DIA EN RESUMEN")

            VStack(alignment: .leading, spacing: 18) {
                Text("\"Hoy empezaste con calma, pero el cierre del turno estuvo pesado. Tu energia bajo rapido despues de las 4 PM, pero mantuviste un buen ritmo.\"")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Color(red: 0.29, green: 0.35, blue: 0.45))
                    .lineSpacing(5)

                Divider()
                    .overlay(Color(red: 0.90, green: 0.92, blue: 0.96))

                Label("Generado por IA basado en tus registros", systemImage: "waveform.path.ecg")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Color(red: 0.56, green: 0.62, blue: 0.76))
            }
            .padding(20)
            .background(cardBackground)
        }
    }

    var quickCheckInSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                sectionTitle("CHECK-IN RAPIDO")
                Spacer()

                Button {
                } label: {
                    Label("Ver mas", systemImage: "arrow.right")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(Color(red: 0.24, green: 0.45, blue: 0.80))
                }
                .buttonStyle(.plain)
            }

            HStack(spacing: 14) {
                ForEach(quickActions) { action in
                    Button {
                    } label: {
                        VStack(spacing: 14) {
                            Image(systemName: action.symbol)
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(action.tint)
                                .frame(width: 50, height: 50)
                                .background(Circle().fill(action.tint.opacity(0.10)))

                            Text(action.title)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(Color(red: 0.34, green: 0.40, blue: 0.50))
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 124)
                        .background(cardBackground(cornerRadius: 24))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    var motiveCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("TU MOTIVO")

            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.54, green: 0.69, blue: 0.83),
                                Color(red: 0.84, green: 0.91, blue: 0.96)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 176)
                    .overlay(alignment: .topLeading) {
                        Circle()
                            .fill(.white.opacity(0.34))
                            .frame(width: 140, height: 140)
                            .blur(radius: 10)
                            .offset(x: -24, y: -28)
                    }

                HStack(alignment: .bottom, spacing: 14) {
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.83, green: 0.89, blue: 0.95),
                                    Color(red: 0.36, green: 0.53, blue: 0.70)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 112, height: 120)
                        .overlay {
                            Image(systemName: "figure.wave")
                                .font(.system(size: 34, weight: .medium))
                                .foregroundStyle(.white.opacity(0.92))
                        }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Sigue por ti")
                            .font(.system(size: 21, weight: .bold))
                            .foregroundStyle(.white)

                        Text("Recuerda que cada turno tambien construye la vida que quieres fuera del hospital.")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(.white.opacity(0.86))
                    }
                    .padding(.bottom, 8)
                }
                .padding(18)
            }
        }
    }

    var voiceButton: some View {
        Button {
        } label: {
            Image(systemName: "mic.fill")
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 68, height: 68)
                .background(
                    Circle()
                        .fill(Color(red: 0.20, green: 0.46, blue: 0.86))
                )
        }
        .buttonStyle(.plain)
        .shadow(color: Color(red: 0.20, green: 0.46, blue: 0.86).opacity(0.28), radius: 16, y: 10)
    }

    func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 13, weight: .bold))
            .kerning(1.0)
            .foregroundStyle(Color(red: 0.62, green: 0.68, blue: 0.78))
    }

    var cardBackground: some View {
        RoundedRectangle(cornerRadius: 26, style: .continuous)
            .fill(.white.opacity(0.96))
            .shadow(color: .black.opacity(0.045), radius: 16, y: 8)
    }

    func cardBackground(cornerRadius: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.white.opacity(0.96))
            .shadow(color: .black.opacity(0.04), radius: 12, y: 6)
    }
}

private struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let symbol: String
    let tint: Color
}

#Preview {
    InicioView()
}
