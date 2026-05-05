//
//  JardinView.swift
//  Inicio
//
//  Created by Emanuel Altuzar on 05/05/26.
//

import SwiftUI
import Charts

struct JardinView: View {
    private let chartPoints = [
        RecoveryPoint(day: "Lun", energy: 88, workload: 86),
        RecoveryPoint(day: "Mar", energy: 68, workload: 67),
        RecoveryPoint(day: "Mie", energy: 48, workload: 46),
        RecoveryPoint(day: "Jue", energy: 73, workload: 71),
        RecoveryPoint(day: "Vie", energy: 89, workload: 88)
    ]

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            background

            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 26) {
                        header
                        titleBlock
                        chartCard
                        insightCard
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                    .padding(.bottom, 120)
                }
            }

            voiceButton
                .padding(.trailing, 22)
                .padding(.bottom, 94)
        }
    }
}

private extension JardinView {
    var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.96, green: 0.97, blue: 0.99),
                Color(red: 0.99, green: 0.99, blue: 1.00)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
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

    var titleBlock: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Jardin de Recuperacion")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(Color(red: 0.18, green: 0.23, blue: 0.33))

            Text("Insights diarios para cuidar tu energia.")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Color(red: 0.47, green: 0.54, blue: 0.66))
        }
    }

    var chartCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 10) {
                Image(systemName: "waveform.path.ecg")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color(red: 0.58, green: 0.65, blue: 0.82))

                Text("Tu Ritmo vs Carga de Trabajo")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(red: 0.23, green: 0.33, blue: 0.50))
            }

            Chart(chartPoints) { item in
                LineMark(
                    x: .value("Dia", item.day),
                    y: .value("Energia", item.energy)
                )
                .foregroundStyle(Color(red: 0.97, green: 0.80, blue: 0.22))
                .lineStyle(StrokeStyle(lineWidth: 3, lineCap: .round, dash: [5, 5]))
                .interpolationMethod(.catmullRom)

                LineMark(
                    x: .value("Dia", item.day),
                    y: .value("Carga", item.workload)
                )
                .foregroundStyle(Color(red: 0.17, green: 0.38, blue: 0.72))
                .lineStyle(StrokeStyle(lineWidth: 3, lineCap: .round))
                .interpolationMethod(.catmullRom)
            }
            .frame(height: 220)
            .chartYScale(domain: 0...100)
            .chartXAxis {
                AxisMarks(values: chartPoints.map(\.day)) { value in
                    AxisValueLabel()
                        .foregroundStyle(Color(red: 0.60, green: 0.67, blue: 0.77))
                        .font(.system(size: 12, weight: .medium))
                }
            }
            .chartYAxis {
                AxisMarks(values: [0, 25, 50, 75, 100]) { value in
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 1, dash: [2, 4]))
                        .foregroundStyle(Color(red: 0.89, green: 0.91, blue: 0.95))
                    AxisValueLabel()
                        .foregroundStyle(Color(red: 0.68, green: 0.73, blue: 0.81))
                        .font(.system(size: 11, weight: .medium))
                }
            }

            HStack(spacing: 14) {
                legendItem(color: Color(red: 0.97, green: 0.80, blue: 0.22), title: "Tu Energia")
                legendItem(color: Color(red: 0.17, green: 0.38, blue: 0.72), title: "Carga de Trabajo")
            }
        }
        .padding(20)
        .background(cardBackground(cornerRadius: 28))
    }

    var insightCard: some View {
        HStack(alignment: .top, spacing: 14) {
            Circle()
                .fill(.white)
                .frame(width: 48, height: 48)
                .overlay {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color(red: 0.22, green: 0.43, blue: 0.76))
                }
                .shadow(color: .black.opacity(0.04), radius: 8, y: 3)

            VStack(alignment: .leading, spacing: 8) {
                Text("Recuperacion Constante")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(red: 0.21, green: 0.39, blue: 0.71))

                Text("Detectamos que los jueves de quincena tu recuperacion tarda 4 horas mas. Considera una pausa breve.")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Color(red: 0.36, green: 0.42, blue: 0.52))
                    .lineSpacing(3)
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(red: 0.96, green: 0.98, blue: 1.00))
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(Color(red: 0.86, green: 0.91, blue: 0.98), lineWidth: 1.5)
                )
                .shadow(color: .black.opacity(0.04), radius: 14, y: 8)
        )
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
    func legendItem(color: Color, title: String) -> some View {
        HStack(spacing: 6) {
            Circle()
                .fill(color)
                .frame(width: 12, height: 12)

            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Color(red: 0.60, green: 0.67, blue: 0.77))
        }
    }

    func cardBackground(cornerRadius: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.white.opacity(0.97))
            .shadow(color: .black.opacity(0.045), radius: 16, y: 8)
    }
}

private struct RecoveryPoint: Identifiable {
    let id = UUID()
    let day: String
    let energy: Int
    let workload: Int
}

#Preview {
    JardinView()
}
