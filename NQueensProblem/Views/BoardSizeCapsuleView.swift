import SwiftUI

struct BoardSizeCapsule: View {
    let size: Int
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Text("\(size)x\(size)")
            .font(.subheadline)
            .fontWeight(isSelected ? .semibold : .regular)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.accentColor : Color(.systemGray5))
            )
            .foregroundStyle(isSelected ? .white : .primary)
            .onTapGesture {
                onTap()
            }
    }
}
