import SwiftUI

@available(iOS 17.0, *)
struct TransformationView: View {
    @State private var showingInfoAlert = false
    @State private var showingTimeLapse = false
    
    @EnvironmentObject private var disciplineManager: DisciplineManager
    
    let imageNames = (1...30).map { "day\($0)" }
    
    var currentData: [DailyProgress] {
        MockTransformationData.generate120DayChallenge(startDate: disciplineManager.goalStartDate)
    }
    
    var burnedDays: Int { currentData.filter { $0.tasksCompleted >= 5 && $0.tasksCompleted < 15 }.count }
    var goldenDays: Int { currentData.filter { $0.tasksCompleted >= 15 }.count }
    var totalEffortTime: String { "\(currentData.reduce(0) { $0 + $1.tasksCompleted } / 2)h" }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 30) {
                        
                        VStack(alignment: .leading, spacing: 0) {
                            Text("Consistency leaves a shape.")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 24)
            
                        VStack(alignment: .leading, spacing: 4) {
                        
                            if let goalTitle = disciplineManager.goalTitle, !goalTitle.isEmpty {
                                Text(goalTitle.uppercased())
                                    .font(.title3)
                                    .fontWeight(.black)
                                    .foregroundColor(.orange)
                            }
                           
                            TransformationGraphView(data: currentData, selectedDate: Date())
                                .frame(height: 260)
                        }
                        .padding(.horizontal, 24)
                        
                      
                        HStack(spacing: 12) {
                            StatCardView(icon: "flame.fill", title: "Burned Days", value: "\(burnedDays)", accentColor: .orange)
                            StatCardView(icon: "circle.fill", title: "Golden Days", value: "\(goldenDays)", accentColor: .yellow)
                            StatCardView(icon: "clock", title: "Total Time", value: totalEffortTime, accentColor: .blue)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 24)
                    
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Journey")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Button {
                                showingTimeLapse = true
                            } label: {
                                ZStack {
                                    Image(imageNames.last ?? "day1")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 180)
                                        .frame(maxWidth: .infinity)
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                        .overlay(RoundedRectangle(cornerRadius: 16).fill(Color.black.opacity(0.4)))
                                    
                                    VStack(spacing: 8) {
                                        Image(systemName: "play.circle.fill")
                                            .font(.system(size: 54))
                                            .foregroundColor(.white)
                                            .shadow(radius: 4)
                                        
                                        Text("Play Time-Lapse")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal, 24)
                        
                        TransformationPhotoStripView()
                            .padding(.horizontal, 24)
                            .padding(.bottom, 40)
                    }
                }
            }
            .navigationTitle("Transformation")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                  
                    Button { showingInfoAlert = true } label: { Image(systemName: "info.circle").fontWeight(.bold) }.tint(.orange)
                }
            }
            .alert("Transformation", isPresented: $showingInfoAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your daily discipline maps your transformation. The higher the peak, the greater the consistency.")
            }
       
        }
        .preferredColorScheme(.dark)
    }
}

@available(iOS 17.0, *)
struct StatCardView: View {
    let icon: String
    var title: String
    var value: String
    var accentColor: Color
    
    var body: some View {
        VStack(alignment: .center, spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(accentColor)
                .font(.title3)
                .padding(10)
                .background(
                    Circle()
                        .fill(accentColor.opacity(0.15))
                )
                .overlay(
                    Circle()
                        .stroke(accentColor.opacity(0.3), lineWidth: 1)
                )
            
            VStack(alignment: .center, spacing: 4) {
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .minimumScaleFactor(0.8)
                
                Text(title)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.8)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .center)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(UIColor.systemGray6).opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

// MARK: - Preview
@available(iOS 17.0, *)
#Preview {
    TransformationView()
        .environmentObject(DisciplineManager())
}
