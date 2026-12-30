import SwiftUI

struct ContentView: View {
    @State private var height: Double = 170   // cm
    @State private var weight: Double = 65    // kg

    private var result: BMICalculator {
        BMICalculator(heightInCm: height, weightInKg: weight)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Your Details") {
                    VStack(alignment: .leading) {
                        Text("Height: \(Int(height)) cm")
                        Slider(value: $height, in: 100...220, step: 1)
                    }
                    VStack(alignment: .leading) {
                        Text("Weight: \(Int(weight)) kg")
                        Slider(value: $weight, in: 30...150, step: 1)
                    }
                }

                Section("Your Result") {
                    VStack(spacing: 8) {
                        Text(String(format: "%.1f", result.bmi))
                            .font(.system(size: 56, weight: .bold))
                            .foregroundColor(result.color)
                        Text(result.category)
                            .font(.title3)
                            .fontWeight(.semibold)
                        Text(result.advice)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section("BMI Categories") {
                    categoryRow("Underweight", "Below 18.5", .blue)
                    categoryRow("Normal", "18.5 - 24.9", .green)
                    categoryRow("Overweight", "25.0 - 29.9", .orange)
                    categoryRow("Obese", "30.0 and above", .red)
                }
            }
            .navigationTitle("BMI Calculator")
        }
    }

    private func categoryRow(_ name: String, _ range: String, _ color: Color) -> some View {
        HStack {
            Circle().fill(color).frame(width: 12, height: 12)
            Text(name)
            Spacer()
            Text(range).foregroundColor(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
