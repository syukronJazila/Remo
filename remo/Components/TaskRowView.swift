//
//  TaskRowView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct TaskRowView: View {
    @Binding var task: TaskModel
    
    // Closure pemicu aksi untuk diolah di view induk (HomeView)
    var onDelete: () -> Void
    var onDuplicate: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Tombol Centang Tugas (22x22 pt)
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    task.isCompleted.toggle()
                }
            }) {
                ZStack {
                    if task.isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .resizable()
                            .frame(width: 22, height: 22)
                            .foregroundColor(.green)
                    } else {
                        Circle()
                            .stroke(Color(.separator), lineWidth: 1.5)
                            .frame(width: 22, height: 22)
                    }
                }
            }
            .buttonStyle(.plain)
            
            // Konten Informasi Tugas
            VStack(alignment: .leading, spacing: 4) {
                Text(task.name)
                    .font(.body)
                    .foregroundColor(task.isCompleted ? Color(.secondaryLabel) : Color(.label))
                    .strikethrough(task.isCompleted, color: Color(.secondaryLabel))
                
                HStack(spacing: 6) {
                    Text(task.dateTimeString)
                        .foregroundColor(task.isCompleted ? Color(.secondaryLabel) : (task.isOverdue ? Color(.systemRed) : Color(.systemGreen)))
                    
                    HStack(spacing: 4) {
                        Text("•")
                            .foregroundColor(Color(.secondaryLabel))
                        
                        if task.hasRepeat {
                            Image(systemName: "repeat")
                                .imageScale(.small)
                            Text("Repeat")
                        } else {
                            Text("No Repeat")
                        }
                    }
                    .foregroundColor(Color(.secondaryLabel))
                }
                .font(.caption)
            }
        }
        .padding(.vertical, 2)
        // Swipe Actions
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            // Tombol Hapus (Destructive)
            Button(role: .destructive, action: onDelete) {
                Text("Delete")
                Image(systemName: "trash")
            }
            
            // Tombol Duplikat (Warna Biru Sistem)
            Button(action: onDuplicate) {
                Text("Duplicate")
                Image(systemName: "plus.square.on.square")
            }
            .tint(.blue)
        }
    }
}
