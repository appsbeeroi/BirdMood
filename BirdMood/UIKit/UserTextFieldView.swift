import SwiftUI

struct UserTextFieldView: View {
    
    @Binding var text: String
    
    @FocusState.Binding var isFocused: Bool
    
    var body: some View {
        HStack {
            TextField("", text: $text, prompt: Text("Write here...")
                .foregroundColor(.userAquamarine.opacity(0.5)))
            .font(.raleway(with: 22, and: .regular))
            .foregroundStyle(.userAquamarine)
            .focused($isFocused)
            
            if text != "" {
                Button {
                    text = ""
                    isFocused = false
                } label: {
                    Image(systemName: "multiply.circle.fill")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(.userGray)
                }
            }
        }
        .frame(height: 65)
        .padding(.horizontal, 20)
        .background(.white)
        .cornerRadius(20)
    }
}
