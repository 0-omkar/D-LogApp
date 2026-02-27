import SwiftUI

@available(iOS 17.0, *)
struct FitnessLifeGridView: View {
    let cells: [DayCell]
    
    private let circleSize: CGFloat = 28
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 7)
    private let cornerRadius: CGFloat = 20
    
    private func isToday(date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }
 
    private func textColor(for cell: DayCell) -> Color {
        if isToday(date: cell.date) { return .black }
        
        switch cell.state {
        case .plasma: return .black
        case .flame: return .white
        case .ash: return Color.white.opacity(0.3)
        default: return .white
        }
    }
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
              
                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        LazyVGrid(columns: columns, spacing: 14) {
                            ForEach(cells, id: \.dayNumber) { cell in
                                
                               
                                ZStack {
                                    Circle()
                                        .fill(isToday(date: cell.date) ? Color.white : cell.state.color)
                                        .frame(width: circleSize, height: circleSize)
                                        .shadow(color: .white.opacity(isToday(date: cell.date) ? 0.6 : 0), radius: 4)
                                    
                                    Text("\(cell.dayNumber)")
                                        .font(.system(size: 11, weight: .bold, design: .rounded))
                                        .foregroundColor(textColor(for: cell))
                                }
                                .id(cell.dayNumber)
                                
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                    }
                    .onAppear {
                        scrollToBottom(proxy: proxy)
                    }
              
                    .onChange(of: cells.count) { _, _ in
                        scrollToBottom(proxy: proxy)
                    }
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .background(RoundedRectangle(cornerRadius: cornerRadius).fill(Color(white: 0.15).opacity(0.6)))
            .overlay(RoundedRectangle(cornerRadius: cornerRadius).stroke(Color.orange, lineWidth: 1))
        }
    }
    
  
    private func scrollToBottom(proxy: ScrollViewProxy) {
     
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.easeOut(duration: 0.3)) {
                if let todayCell = cells.first(where: { isToday(date: $0.date) }) {
            
                    proxy.scrollTo(todayCell.dayNumber, anchor: .bottom)
                } else if let lastCell = cells.last {
                   
                    proxy.scrollTo(lastCell.dayNumber, anchor: .bottom)
                }
            }
        }
    }
}
