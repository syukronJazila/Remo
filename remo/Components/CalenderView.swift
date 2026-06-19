//
//  CalenderView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct CalendarView: View {
    @Binding var selectedDate: Date
    @Binding var currentMonth: Date
    @Binding var isCollapsed: Bool
    
    @State private var dragOffset: CGFloat = 0
    
    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)
    private let dayLabels = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]

    private var monthTitle: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: currentMonth)
    }

    private var daysInMonth: [Date?] {
        guard
            let range = calendar.range(of: .day, in: .month, for: currentMonth),
            let firstDay = calendar.date(
                from: calendar.dateComponents([.year, .month], from: currentMonth)
            )
        else {
            return []
        }

        let weekday = calendar.component(.weekday, from: firstDay) - 1
        var days: [Date?] = Array(repeating: nil, count: weekday)

        for day in range {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstDay) {
                days.append(date)
            }
        }

        return days
    }

    private var collapsedWeek: [Date] {
        guard let weekInterval = calendar.dateInterval(of: .weekOfYear, for: selectedDate) else {
            return []
        }

        return (0..<7).compactMap {
            calendar.date(byAdding: .day, value: $0, to: weekInterval.start)
        }
    }

    var body: some View {
        VStack() {

            HStack(alignment: .center) {

                Button {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        isCollapsed.toggle()
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(monthTitle)
                            .font(.headline)
                            .foregroundColor(Color(.label))

                        Image(systemName: isCollapsed ? "chevron.right" : "chevron.down")
                            .font(.body)
                            .foregroundColor(.main)
                    }
                }
                .buttonStyle(.plain)

                Spacer()

                if !isCollapsed {

                    HStack(spacing: 20) {

                        Button {
                            currentMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth)!
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.title3)
                                .foregroundColor(.main)
                        }

                        Button {
                            currentMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth)!
                        } label: {
                            Image(systemName: "chevron.right")
                                .font(.title3)
                                .foregroundColor(.main)
                        }
                    }
                }
            }
            .padding(.bottom, 6)

            LazyVGrid(columns: columns, spacing: 4) {

                ForEach(dayLabels, id: \.self) { label in
                    Text(label)
                        .font(.caption2)
                        .foregroundColor(Color(.secondaryLabel))
                        .frame(maxWidth: .infinity)
                }

                if isCollapsed {

                    ForEach(collapsedWeek, id: \.self) { date in
                        dayCell(for: date)
                    }

                } else {

                    ForEach(0..<daysInMonth.count, id: \.self) { index in

                        if let date = daysInMonth[index] {

                            dayCell(for: date)

                        } else {

                            Color.clear
                                .frame(height: 36)
                        }
                    }
                }
            }
            
            VStack(){
                
                Button(action: {
                    
                }) {
                    Capsule()
                        .fill(Color(.tertiaryLabel))
                        .frame(width: 36, height: 4)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 40)
                .padding(.bottom, 8)
                .gesture(
                    DragGesture(minimumDistance: 1)
                        .onChanged { value in
                            if value.translation.height < -5 {
                                // Threshold ke atas → collapse
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    isCollapsed = true
                                }
                            } else if value.translation.height > 5 {
                                // Threshold ke bawah → expand
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    isCollapsed = false
                                }
                            }
                        }
                )
            
                Divider()
            }
        }
        .padding(.top, 12)
        .offset(y: dragOffset) // efek stretch, naik-turun saat drag
        .animation(.easeInOut(duration: 0.25), value: isCollapsed)
        .animation(.interactiveSpring(), value: dragOffset)
    }

    @ViewBuilder
    private func dayCell(for date: Date) -> some View {

        let isToday = calendar.isDateInToday(date)
        let isSelected = calendar.isDate(date, inSameDayAs: selectedDate)
        let dayNumber = calendar.component(.day, from: date)

        Button {
            selectedDate = date
        } label: {
            Text("\(dayNumber)")
                .font(.subheadline)
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background {
                    if isSelected {
                        Circle()
                            .fill(Color.red.opacity(0.15))
                            .frame(width: 34, height: 34)
                    }
                }
                .foregroundColor(
                    isSelected ? .main :
                    isToday ? .main :
                    Color(.label)
                )
                .fontWeight(
                    isToday || isSelected
                    ? .semibold
                    : .regular
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var selectedDate = Date()
    @Previewable @State var currentMonth = Date()
    @Previewable @State var isCalendarCollapsed = false

    CalendarView(
        selectedDate: $selectedDate,
        currentMonth: $currentMonth,
        isCollapsed: $isCalendarCollapsed
    )
    .padding(.horizontal, 16)
}
