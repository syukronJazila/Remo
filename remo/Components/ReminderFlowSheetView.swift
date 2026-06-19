//
//  ReminderFlowSheetView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI

struct ReminderFlowSheetView: View {

    @Environment(\.dismiss) private var dismiss

    // MARK: - Data
    struct FlowSection {
        let icon: String
        let color: Color
        let title: String
        let description: String
    }
    
    private let sections: [FlowSection] = [
        .init(
            icon: "bell.fill",
            color: .yellow,
            title: "Before Due",
            description: "Get notified before a task is due."
        ),
        .init(
            icon: "alarm.waves.left.and.right.fill",
            color: .green,
            title: "Due Time",
            description: "An alarm appears when the task is due."
        ),
        .init(
            icon: "bell.fill",
            color: .red,
            title: "Overdue",
            description: "Keep receiving notification reminder until the task is completed."
        ),
        .init(
            icon: "book.pages.fill",
            color: .gray,
            title: "Note",
            description: "Tasks without a due time won't trigger reminders or alarms."
        )
    ]

    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            ZStack {
                Text("Reminder Flow")
                    .font(.headline)
                    .fontWeight(.semibold)

                HStack {
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Circle()
                                .fill(Color(.systemGray5))
                                .frame(width: 44, height: 44)
                            Image(systemName: "xmark")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(.label))
                        }
                    }

                    Spacer()
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 32)

            // MARK: Sections
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    ForEach(sections, id: \.title) { section in
                        VStack(alignment: .leading, spacing: 12) {

                            HStack(spacing: 8) {
                                Image(systemName: section.icon)
                                    .foregroundStyle(section.color)

                                Text(section.title)
                                    .font(.body)
                                    .fontWeight(.semibold)
                                    .foregroundColor(Color(.label))
                            }

                            // Description Card
                            Text(section.description)
                                .font(.body)
                                .foregroundColor(Color(.label))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(Color(.secondarySystemGroupedBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }
                    
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    ReminderFlowSheetView()
}
