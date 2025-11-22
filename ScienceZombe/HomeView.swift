import SwiftUI

struct SubjectButton: View {
    let name: String
    let index: Int
    @Binding var selectedSubjectIndex: Int?
    
    var body: some View {
        let isSelected = selectedSubjectIndex == index
        let baseSize: CGFloat = isSelected ? 120 : 100
        let fontSize: CGFloat = isSelected ? 20 : 18
        let backgroundColor = isSelected ? Color.blue : Color.gray.opacity(0.3)
        let textColor = isSelected ? Color.white : Color.blue
        
        return Button {
            selectedSubjectIndex = index
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(backgroundColor)
                    .frame(width: baseSize, height: baseSize)
                    .shadow(radius: isSelected ? 8 : 3)
                
                Text(name)
                    .font(.system(size: fontSize, weight: .bold))
                    .foregroundColor(textColor)
            }
            .animation(.easeInOut(duration: 0.2), value: isSelected)
        }
    }
}

struct HomeView: View {
    @State private var selectedSubjectIndex: Int? = nil
    
    let subjectOptions = ["Biology", "Chemistry", "Physics"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.yellow
                    .opacity(0.1)
                    .ignoresSafeArea()
                VStack(spacing: 30) {
                    
                    Text("SciQ!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.purple)
                        .multilineTextAlignment(.center)
                    
                    Text("Choose Your Subject")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    
                    HStack(spacing: 20) {
                        ForEach(0..<subjectOptions.count, id: \.self) { index in
                            SubjectButton(name: subjectOptions[index], index: index, selectedSubjectIndex: $selectedSubjectIndex)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 40)
                    
                    NavigationLink {
                        ContentView(subject: subjectOptions[selectedSubjectIndex ?? 1])
                    } label: {
                        Text("Start Learning")
                            .font(.system(size: 50))
                            .fontWeight(.bold)
                            .foregroundStyle(.purple)
                            .padding(20)
                            .background(.yellow)
                            .cornerRadius(30)
                    }
                }
                Spacer()
            }
        }
    }
}

#Preview {
    HomeView()
}
