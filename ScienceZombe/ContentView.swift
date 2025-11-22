//
//  ContentView.swift
//  ScienceZombe
//
//  Created by Kornpong Swatdipong on 10/6/2568 BE.
//

import SwiftUI

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let choice1: String
    let choice2: String
    let correctAnswer: String
    let subject: String
}

struct ContentView: View {
    let subject: String
    
    @State private var allQuestions: [Question] = []
    @State private var currentQuestionIndex: Int = 0
    @State private var score: Int = 0
    @State private var isGameOver: Bool = false
    @State private var timer: Timer? = nil
    @State private var timerProgress: CGFloat = 1.0
    @State private var shuffledChoices: [String] = []
    let timerDuration: CGFloat = 5.0
    
    static let allQuestionsPool: [Question] = [
        // Chemistry
        Question(text: "Inert gas", choice1: "Kr", choice2: "V", correctAnswer: "Kr", subject: "Chemistry"),
        Question(text: "Sulfur difluoride", choice1: "SF₂", choice2: "SiFr₃", correctAnswer: "SF₂", subject: "Chemistry"),
        Question(text: "How do you pronounce NaCl?", choice1: "Sodium chloride", choice2: "Sodium monchloride", correctAnswer: "Sodium chloride", subject: "Chemistry"),
        Question(text: "What is the molecular formula of water?", choice1: "H₂O", choice2: "HO₂", correctAnswer: "H₂O", subject: "Chemistry"),
        Question(text: "Which acid is found in vinegar?", choice1: "Acetic acid", choice2: "Citric acid", correctAnswer: "Acetic acid", subject: "Chemistry"),
        Question(text: "Which element has atomic number 6?", choice1: "Carbon", choice2: "Nitrogen", correctAnswer: "Carbon", subject: "Chemistry"),
        Question(text: "What is the positive ion of sodium?", choice1: "Na⁺", choice2: "Cl⁻", correctAnswer: "Na⁺", subject: "Chemistry"),
        Question(text: "Which of the following is a noble gas?", choice1: "Argon", choice2: "Calcium", correctAnswer: "Argon", subject: "Chemistry"),
        Question(text: "What is the chemical symbol for gold?", choice1: "Au", choice2: "Ag", correctAnswer: "Au", subject: "Chemistry"),
        Question(text: "What is the pH of a neutral solution?", choice1: "7", choice2: "0", correctAnswer: "7", subject: "Chemistry"),
        Question(text: "Which of these is a compound?", choice1: "H₂O", choice2: "O₂", correctAnswer: "H₂O", subject: "Chemistry"),
        Question(text: "What type of bond forms between metals and nonmetals?", choice1: "Ionic bond", choice2: "Covalent bond", correctAnswer: "Ionic bond", subject: "Chemistry"),
        Question(text: "What gas do plants release during photosynthesis?", choice1: "Oxygen", choice2: "Carbon dioxide", correctAnswer: "Oxygen", subject: "Chemistry"),
        Question(text: "Which particle has a negative charge?", choice1: "Electron", choice2: "Proton", correctAnswer: "Electron", subject: "Chemistry"),



        // Biology
        Question(text: "Which cell controls the brain?", choice1: "Neuron", choice2: "Red blood cell", correctAnswer: "Neuron", subject: "Biology"),
        Question(text: "Where is DNA found?", choice1: "Nucleus", choice2: "Ribosome", correctAnswer: "Nucleus", subject: "Biology"),
        Question(text: "What is the basic unit of life?", choice1: "Cell", choice2: "Organ", correctAnswer: "Cell", subject: "Biology"),
        Question(text: "Which organ filters waste in the body?", choice1: "Kidney", choice2: "Heart", correctAnswer: "Kidney", subject: "Biology"),
        Question(text: "Which system controls body movement?", choice1: "Nervous system", choice2: "Digestive system", correctAnswer: "Nervous system", subject: "Biology"),
        Question(text: "What substance do plants use to make food?", choice1: "Chlorophyll", choice2: "Calcium", correctAnswer: "Chlorophyll", subject: "Biology"),
        Question(text: "What do we call organisms without a nucleus?", choice1: "Prokaryote", choice2: "Eukaryote", correctAnswer: "Prokaryote", subject: "Biology"),
        Question(text: "What part of the cell contains genetic material?", choice1: "Nucleus", choice2: "Cytoplasm", correctAnswer: "Nucleus", subject: "Biology"),
        Question(text: "Which organ pumps blood?", choice1: "Heart", choice2: "Liver", correctAnswer: "Heart", subject: "Biology"),
        Question(text: "Which system is responsible for breaking down food?", choice1: "Digestive system", choice2: "Respiratory system", correctAnswer: "Digestive system", subject: "Biology"),
        Question(text: "What is the powerhouse of the cell?", choice1: "Mitochondria", choice2: "Golgi body", correctAnswer: "Mitochondria", subject: "Biology"),
        Question(text: "Which blood cells fight infection?", choice1: "White blood cells", choice2: "Red blood cells", correctAnswer: "White blood cells", subject: "Biology"),
        Question(text: "How many chromosomes are in a human cell?", choice1: "46", choice2: "23", correctAnswer: "46", subject: "Biology"),
        Question(text: "Which part of the plant absorbs water?", choice1: "Roots", choice2: "Leaves", correctAnswer: "Roots", subject: "Biology"),

        // Physics
        Question(text: "What is Earth's gravitational acceleration?", choice1: "9.8 m/s²", choice2: "6.67 N/kg", correctAnswer: "9.8 m/s²", subject: "Physics"),
        Question(text: "How fast does light travel in a vacuum?", choice1: "3×10^8 m/s", choice2: "3×10^6 m/s", correctAnswer: "3×10^8 m/s", subject: "Physics"),
        Question(text: "Gravitational potential energy depends on:", choice1: "Mass and height", choice2: "Only mass", correctAnswer: "Mass and height", subject: "Physics"),
        Question(text: "What is the unit of force?", choice1: "Newton", choice2: "Joule", correctAnswer: "Newton", subject: "Physics"),
        Question(text: "Which tool is used to measure electrical resistance?", choice1: "Ohmmeter", choice2: "Voltmeter", correctAnswer: "Ohmmeter", subject: "Physics"),
        Question(text: "Sound travels fastest in:", choice1: "Solids", choice2: "Vacuum", correctAnswer: "Solids", subject: "Physics"),
        Question(text: "What does Newton's third law state?", choice1: "Every action has an equal and opposite reaction", choice2: "An object remains at rest or in uniform motion", correctAnswer: "Every action has an equal and opposite reaction", subject: "Physics"),
        Question(text: "What is the formula for speed?", choice1: "Distance ÷ Time", choice2: "Mass × Acceleration", correctAnswer: "Distance ÷ Time", subject: "Physics"),
        Question(text: "What is the SI unit of energy?", choice1: "Joule", choice2: "Watt", correctAnswer: "Joule", subject: "Physics"),
        Question(text: "What causes an object to accelerate?", choice1: "Force", choice2: "Mass", correctAnswer: "Force", subject: "Physics"),
        Question(text: "Which quantity is a vector?", choice1: "Velocity", choice2: "Speed", correctAnswer: "Velocity", subject: "Physics"),
        Question(text: "What device measures current?", choice1: "Ammeter", choice2: "Thermometer", correctAnswer: "Ammeter", subject: "Physics"),
        Question(text: "Which wave needs a medium to travel?", choice1: "Sound", choice2: "Light", correctAnswer: "Sound", subject: "Physics"),
        Question(text: "Which law explains why we wear seatbelts?", choice1: "Newton's First Law", choice2: "Newton's Third Law", correctAnswer: "Newton's First Law", subject: "Physics"),


    ]
    
    var body: some View {
        ZStack {
            Color.yellow.opacity(0.1).ignoresSafeArea()
            
            VStack {
                if isGameOver {
                    Text("Game Over")
                        .font(.largeTitle)
                        .padding()
                    
                    Text("Your score: \(score)")
                        .font(.title)
                        .padding()
                    
                    Button("Try again") {
                        resetGame()
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                } else {
                    Text("\(subject) Quiz")
                        .font(.title)
                        .fontWeight(.semibold)
                        .padding(.bottom, 10)
                    
                    Text("score: \(score)")
                        .font(.headline)
                        .padding(.bottom, 20)
                    
                    if currentQuestionIndex < allQuestions.count {
                        let currentQuestion = allQuestions[currentQuestionIndex]
                        
                        Text(currentQuestion.text)
                            .font(.title2)
                            .padding()
                        
                        HStack {
                            Button(action: {
                                checkAnswer(shuffledChoices[0])
                            }) {
                                Text(shuffledChoices[0])
                                    .font(.title3)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(shuffledChoices[0] == currentQuestion.choice1 ? Color.green : Color.orange)
                                    .foregroundColor(.white)
                                    .cornerRadius(15)
                            }
                            
                            Button(action: {
                                checkAnswer(shuffledChoices[1])
                            }) {
                                Text(shuffledChoices[1])
                                    .font(.title3)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(shuffledChoices[1] == currentQuestion.choice1 ? Color.green : Color.orange)
                                    .foregroundColor(.white)
                                    .cornerRadius(15)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                ZStack(alignment: .leading) {
                    Rectangle()
                        .frame(height: 10)
                        .foregroundColor(Color.gray.opacity(0.3))
                        .cornerRadius(5)
                    
                    Rectangle()
                        .frame(width: timerProgress * UIScreen.main.bounds.width * 0.9, height: 10)
                        .foregroundColor(.red)
                        .animation(.linear(duration: 0.05), value: timerProgress)
                        .cornerRadius(5)
                }
                .padding(.top, 30)
            }
        }
        .onAppear {
            resetGame()
        }
    }
    
    func loadSubjectQuestions() {
        allQuestions = ContentView.allQuestionsPool.filter { $0.subject == subject }.shuffled()
    }
    
    func checkAnswer(_ chosenAnswer: String) {
        timer?.invalidate()
        if chosenAnswer == allQuestions[currentQuestionIndex].correctAnswer {
            score += 1
            goToNextQuestion()
        } else {
            isGameOver = true
        }
    }
    
    func goToNextQuestion() {
        if currentQuestionIndex + 1 < allQuestions.count {
            currentQuestionIndex += 1
        } else {
            allQuestions.shuffle()
            currentQuestionIndex = 0
        }
        shuffleChoices()
        resetTimer()
    }
    
    func resetTimer() {
        timer?.invalidate()
        timerProgress = 1.0
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            timerProgress -= 0.05 / timerDuration
            if timerProgress <= 0 {
                timer?.invalidate()
                isGameOver = true
            }
        }
    }
    
    func shuffleChoices() {
        if currentQuestionIndex < allQuestions.count {
            let q = allQuestions[currentQuestionIndex]
            shuffledChoices = [q.choice1, q.choice2].shuffled()
        }
    }
    
    func resetGame() {
        loadSubjectQuestions()
        currentQuestionIndex = 0
        score = 0
        isGameOver = false
        shuffleChoices()
        resetTimer()
    }
}

#Preview {
    ContentView(subject: "Biology")
}
