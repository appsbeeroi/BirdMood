import SwiftUI

struct DateSelectorButton: View {
    
    let state: DateSelectorState
    
    @Binding var selectedState: DateSelectorState
    
    var body: some View {
        Button {
            selectedState = state
        } label: {
            Text(state.title)
                .frame(minHeight: 40)
                .padding(.horizontal, 12)
                .background(selectedState == state ? .userBlue : .white)
                .font(.raleway(with: 18, and: .regular))
                .foregroundStyle(selectedState == state ? .white : .gray)
                .cornerRadius(18)
        }
    }
}
