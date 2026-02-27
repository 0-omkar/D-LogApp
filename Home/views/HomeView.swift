import SwiftUI

@available(iOS 17.0, *)
struct HomeView: View {
    @State private var gridCells: [DayCell] = []
    @State private var showingInfo = false
    @State private var showingSetUp = false
    @Binding var selectedTab: Int
    @EnvironmentObject private var disciplineManager: DisciplineManager

    private var goalProgress: (percent: Int, remaining: Int) {
        guard let start = disciplineManager.goalStartDate,
              let end = disciplineManager.goalEndDate else { return (0, 0) }
        
        let calendar = Calendar.current
        let now = Date()
        
        let totalDays = calendar.dateComponents([.day], from: calendar.startOfDay(for: start), to: calendar.startOfDay(for: end)).day ?? 0
        let adjustedTotal = max(1, totalDays + 1)
        
        if now < start { return (0, adjustedTotal) }
        if now > end { return (100, 0) }
        
        let passedDays = calendar.dateComponents([.day], from: calendar.startOfDay(for: start), to: calendar.startOfDay(for: now)).day ?? 0
        
        let percent = Int((Double(passedDays) / Double(adjustedTotal)) * 100)
        let remaining = adjustedTotal - passedDays
        return (percent, remaining)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    if let goalTitle = disciplineManager.goalTitle, !goalTitle.isEmpty {
                    
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(goalTitle.uppercased())
                                    .font(.title2)
                                    .fontWeight(.black)
                                    .foregroundColor(.white)
                                    .padding(.top, 10)
                            }
                            
                            Spacer()
                            
                            Button {
                                showingSetUp = true
                            } label: {
                                HStack(spacing: 4) {
                                    Text("Set Up")
                                    Image(systemName: "chevron.right")
                                }
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.gray)
                                .padding(.top, 10)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                         
                        VStack(alignment: .leading, spacing: 28) {
                            VStack(spacing: 12) {
                                FitnessLifeGridView(cells: gridCells)
                                    .frame(height: UIScreen.main.bounds.height * 0.32)
                                
                                HStack {
                                    Text("\(goalProgress.percent)% COMPLETED").foregroundColor(.orange)
                                    Spacer()
                                    Text("\(goalProgress.remaining) DAYS REMAINING").foregroundColor(.gray)
                                }
                                .font(.caption).fontWeight(.bold).padding(.horizontal, 4)
                            }
                            IdentityCardView(selectedDate: Date())
                            TodaysLearningView().padding(.bottom, 20)
                        }
                        
                    } else {
                 
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("NO ACTIVE MISSION")
                                    .font(.title2)
                                    .fontWeight(.black)
                                    .foregroundColor(.white)
                                    .padding(.top, 10)
                              
                            }
                            Spacer()
                        }
                        
                        Button(action: {
                            showingSetUp = true
                        }) {
                            VStack(spacing: 16) {
                                Image(systemName: "target")
                                    .font(.system(size: 44))
                                    .foregroundColor(.orange)
                                Text("Set Your Goal")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text("Define your mission timeline and parameters\nto generate your discipline grid.")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: UIScreen.main.bounds.height * 0.32)
                            .background(RoundedRectangle(cornerRadius: 20).fill(Color(white: 0.15).opacity(0.6)))
                            .overlay(RoundedRectangle(cornerRadius: 20).strokeBorder(style: StrokeStyle(lineWidth: 1, dash: [8])).foregroundColor(.gray))
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.top, 20)
                    }
                }
                .padding(.horizontal, 20)
            }
            .scrollDismissesKeyboard(.interactively)
            .onTapGesture {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button { showingInfo = true } label: { Image(systemName: "info.circle").fontWeight(.bold) }.tint(.orange)
                }
            }
            .safeAreaInset(edge: .bottom) {
              
                if let goalTitle = disciplineManager.goalTitle, !goalTitle.isEmpty {
                    CurrentMissionView()
                        .padding(.horizontal, 20).padding(.bottom, 20)
                }
            }
            .onAppear { loadData() }
            .onChange(of: disciplineManager.goalStartDate) { _, _ in loadData() }
            .onChange(of: disciplineManager.goalEndDate) { _, _ in loadData() }
            .sheet(isPresented: $showingSetUp) { SetUpSheet() }
            
            .alert("Color Psychology", isPresented: $showingInfo) {
                Button("Got it", role: .cancel) { }
            } message: {
                Text("""
            ⚫ Grey (Ash) – Untouched / Incomplete checklist day

            ⚪ White (Spark) – Today (Focus)

            🟠 Orange (Flame) – Checklist burned day

            🟡 Gold (Plasma) – Golden day — Breaking limits
            """)
                .multilineTextAlignment(.leading)
            }
        }
    }
    
    private func loadData() {
        guard let start = disciplineManager.goalStartDate,
              let end = disciplineManager.goalEndDate else {
            self.gridCells = []
            return
        }
        
        let mockData = MockTransformationData.generate120DayChallenge(startDate: start)
        let states = MockTransformationData.getGridStates(from: mockData, startDate: start)
        
        self.gridCells = GridLogic.generateGoalData(
            startDate: start,
            endDate: end,
            completedDays: states.completed,
            plasmaDays: states.plasma
        )
    }
}
