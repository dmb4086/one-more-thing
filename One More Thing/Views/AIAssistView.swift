import SwiftUI

struct AIAssistView: View {
    @State private var viewModel = AIAssistViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(viewModel.responses) { response in
                            AIBubble(response: response)
                        }
                    }
                    .padding()
                }
                
                Divider()
                
                HStack(spacing: 12) {
                    TextField("Ask anything…", text: $viewModel.inputText, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(1...5)
                    
                    Button {
                        Task { await viewModel.generateResponse() }
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title2)
                            .symbolRenderingMode(.multicolor)
                    }
                    .disabled(viewModel.inputText.isEmpty || viewModel.isProcessing)
                }
                .padding()
                .background(.ultraThinMaterial)
            }
            .navigationTitle("Apple Intelligence")
        }
    }
}

struct AIBubble: View {
    let response: AIResponse
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(response.prompt)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.gray.opacity(0.15), in: Capsule())
            
            Text(response.result)
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
            
            Text(response.createdAt, style: .time)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    AIAssistView()
}
