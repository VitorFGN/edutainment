//
//  ContentView.swift
//  edutainment
//
//  Created by Vitor Grangeia on 29/01/25.
//
import SwiftUI

// Estrutura que representa uma pergunta de multiplicação
struct Question {
    let text: String
    let answer: Int
}

struct ContentView: View {
    @State private var isGameActive = false         // Controla se o jogo está ativo ou nas configurações
    @State private var selectedTable = 2            // Tabuada selecionada pelo usuário
    @State private var numberOfQuestions = 5        // Número de perguntas escolhidas
    @State private var questions = [Question]()     // Array de perguntas geradas
    let questionOptions = [5, 10, 20]

    // Estados do jogo em andamento
    @State private var currentQuestionIndex = 0     // Índice da pergunta atual
    @State private var userAnswer = ""              // Resposta digitada pelo jogador
    @State private var score = 0                    // Pontuação atual
    @State private var gameEnded = false            // Indica se o jogo terminou

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                if !isGameActive {
                    // Tela de configurações antes de iniciar o jogo
                    Text("Multiplication Game")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    // Controle para escolher até qual tabuada praticar
                    Stepper("Up to table: \(selectedTable)", value: $selectedTable, in: 2...12)

                    // Picker para escolher a quantidade de perguntas
                    Picker("Number of questions", selection: $numberOfQuestions) {
                        ForEach(questionOptions, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())

                    // Botão para iniciar o jogo
                    Button("Start Game") {
                        startGame()
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)

                    // Exibe a pontuação da última partida, se houver
                    if score > 0 {
                        Text("Previous score: \(score)/\(questions.count)")
                            .foregroundColor(.green)
                    }

                } else {
                    // Tela do jogo em andamento

                    // Mostra o progresso da pergunta
                    Text("Question \(currentQuestionIndex + 1) of \(questions.count)")
                        .font(.headline)

                    // Mostra a pergunta atual
                    Text(questions[currentQuestionIndex].text)
                        .font(.largeTitle)
                        .bold()

                    // Campo para digitar a resposta
                    TextField("Your answer", text: $userAnswer)
                        .keyboardType(.numberPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 100)

                    // Botão para enviar a resposta
                    Button("Submit") {
                        checkAnswer()
                    }
                    .font(.title3)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            }
            .padding()
            .navigationTitle("Multiplication")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        isGameActive = false // Volta à tela inicial
                    } label: {
                        // Label("Home", systemImage: "house")
                        Image(systemName: "house")
                    }
                }
            }
            // Alerta que aparece ao final do jogo
            .alert("Game Over", isPresented: $gameEnded) {
                Button("Play Again") {
                    resetGame()
                }
                Button("Back to Menu") {
                    isGameActive = false
                }
            } message: {
                Text("You got \(score) out of \(questions.count) correct.")
            }
        }
    }

    // Função que inicia o jogo com base nas configurações
    func startGame() {
        questions = generateQuestions(upTo: selectedTable, count: numberOfQuestions)
        currentQuestionIndex = 0
        score = 0
        userAnswer = ""
        isGameActive = true
        gameEnded = false
    }

    // Função que gera as perguntas de multiplicação
    func generateQuestions(upTo maxTable: Int, count: Int) -> [Question] {
        var generated = [Question]()

        for _ in 0..<count {
            let a = Int.random(in: 1...maxTable)
            let b = Int.random(in: 1...12)
            generated.append(Question(text: "\(a) x \(b)", answer: a * b))
        }

        return generated.shuffled() // Embaralha as perguntas para não ficarem em ordem
    }

    // Função que verifica se a resposta do jogador está correta
    func checkAnswer() {
        guard let answer = Int(userAnswer) else { return } // Garante que a entrada é um número inteiro

        // Se a resposta estiver correta, aumenta a pontuação
        if answer == questions[currentQuestionIndex].answer {
            score += 1
        }

        userAnswer = "" // Limpa o campo de resposta

        // Avança para a próxima pergunta ou encerra o jogo
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
        } else {
            gameEnded = true
        }
    }

    // Reinicia o jogo com as mesmas configurações
    func resetGame() {
        startGame()
    }
}

// Preview para exibição no canvas do Xcode
#Preview {
    ContentView()
}


