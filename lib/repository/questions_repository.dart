import '../models/question_model.dart';

class QuestionsRepository {
  static List<QuestionModel> getPhase1Questions() {
    return [
      QuestionModel(
        text:
            "Qual foi o equipamento lendário que você estava usando no nosso primeiro encontro na hamburgueria?",
        options: [
          "Armadura de Diamante",
          "Vestido Vermelho",
          "Manto da Invisibilidade",
          "Cosplay de JoJo's",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Como acabamos nos conhecendo?",
        options: [
          "Amigos em comum",
          "O Mark Zuckerberg",
          "O destino",
          "Foi um match no Tinder",
        ],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text:
            "Segundo os registros, qual dessas é uma habilidade conhecida sua?",
        options: [
          "Pilotar avião",
          "Cozinhar",
          "Domar dragões",
          "Programar em Assembly",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text:
            "Em uma escala de 0 a 10, o quanto HTML é uma linguagem de programação?",
        options: [
          "10 (Claro!)",
          "Zero (É marcação!)",
          "5 (Talvez)",
          "O que é HTML?",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Onde ocorreu o checkpoint do nosso Primeiro Beijo?",
        options: [
          "No Mosteiro",
          "Na Hamburgueria",
          "Na casa de um dos amigos que nos apresentou",
          "Em cima da moto",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "Qual anime assistimos juntos pela primeira vez?",
        options: ["Naruto", "Frieren", "One Piece", "Dragon Ball"],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "O quê faltou / deu errado no nosso primeiro encontro?",
        options: ["Um Beijo", "Feijoada", "Piadocas Enfadonhas", "Alegria"],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text:
            "Qual veículo foi utilizado para o serviço de 'Uber' no primeiro encontro?",
        options: ["Carro", "Dragão", "Moto", "Cavalo"],
        correctOptionIndex: 2,
      ),
    ];
  }

  static List<QuestionModel> getPhase2Questions() {
    return [
      QuestionModel(
        text: "Qual minha janta preferida?",
        options: ["Sopa", "Cuscuz", "Bolo", "Doces"],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text:
            "Na missão da Cachoeira, qual foi o horário REAL que chegamos em Garanhuns?",
        options: [
          "13:00 (Pontuais)",
          "15:00",
          "17:40 (Atrasadíssimos)",
          "Nunca voltamos",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text:
            "Que horas deveriamos ter chegado em Garanhuns em nossa viagem para a pedra furada?",
        options: [
          "13:00 (Pontuais)",
          "15:00",
          "17:40 (Atrasadíssimos)",
          "Nunca voltarmos",
        ],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text:
            "O que compramos como 'oferenda de paz' para sua mãe pelo atraso?",
        options: [
          "Uma Pizza",
          "Um Bolo",
          "Flores",
          "Um pedido de desculpas escrito",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text:
            "Qual monumento você escalou até o topo na viagem para a pedra furada?",
        options: [
          "O Cristo",
          "Um Cruzeiro",
          "Uma Torre",
          "A Montanha da Perdição",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Quando eu estiver carente, o quê devo fazer?",
        options: [
          "Comprar uma Airgun",
          "Comprar um hamster (Ou dois)",
          "Dar um abraço em você",
          "Socar o saco de pancadas",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        // Aleatória
        text: "O que acontece se dividir zero por zero?",
        options: ["Dá 1", "Dá 0", "Erro (Explode o universo)", "Vira infinito"],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "Onde vimos o por do sol juntos?",
        options: ["Praia", "Cristo do Magano", "Pal Pombo", "Cachoeira"],
        correctOptionIndex: 1,
      ),
    ];
  }

  static List<QuestionModel> getPhase3Questions() {
    return [
      QuestionModel(
        text:
            "Quem era o 'Boss' que atrapalhou nossos beijos no Parque de Diversões?",
        options: [
          "O Segurança",
          "O Primo Yuri",
          "A Chuva",
          "O Vendedor de Pipoca",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "No Ano Novo, tentamos comer Sushi. O que aconteceu?",
        options: [
          "Estava delicioso",
          "Estava fechado",
          "Não gostamos",
          "Pedimos Pizza",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Qual foi o rolê da virada de ano?",
        options: [
          "Comer Sushi",
          "Ir ao super mercado",
          "Rodar a cidade de moto",
          "Ver o natal luz",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "Em um RPG que classe eu escolheria?",
        options: ["Guerreiro", "Mago", "Curandeiro", "Bardo"],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Qual foi o melhor brinquedo do parque de diversões?",
        options: ["Roda gigante", "Lagarta maconheira", "Bate-bate", "Barca"],
        correctOptionIndex: 3,
      ),
      QuestionModel(
        text: "Qual brinquedo Yuri repetiu todas as vezes?",
        options: ["Roda gigante", "Lagarta maconheira", "Bate-bate", "Barca"],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "O quê assistimos no cinema do Sesc?",
        options: ["Madagascar", "Kimmetsu no Yaiba", "Titanic", "Anaconda 37"],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text: "O quê você mais gosta de comer?",
        options: ["Todo e qualquer doce", "Alho poró", "Chocolate", "Sopa"],
        correctOptionIndex: 0,
      ),
    ];
  }

  static List<QuestionModel> getPhase4Questions() {
    return [
      QuestionModel(
        text: "Onde passamos a maior parte do tempo no domingo em Tupanatinga?",
        options: [
          "Na praça",
          "No sítio",
          "Na igreja católica",
          "Dormindo",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "O que mais marcou aquele fim de semana em família?",
        options: [
          "O lugar",
          "A comida",
          "O tempo juntos",
          "A viagem",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "Qual foi o ponto alto da noite de domingo em Tupanatinga?",
        options: [
          "O bolo",
          "A prática de capoeira",
          "Jogamos dama",
          "A ida à igreja",
        ],
        correctOptionIndex: 3,
      ),
      QuestionModel(
        text: "Onde fui forçado a parar em Buíque para 'exploração turística'?",
        options: [
          "Presídio feminino",
          "Posto de gasolina",
          "Letreiro da cidade",
          "Banheiro",
        ],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        text: "Por que eu relutei em ir nessa viagem?",
        options: [
          "Estava com diarreia",
          "Você disse para sua mãe que éramos só amigos",
          "Não gosto de pessoas",
          "A viagem seria cansativa",
        ],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        text: "Durante a missa em Tupanatinga, a maior parte do tempo nós ficamos:",
        options: [
          "Separados",
          "Prestando atenção total",
          "Juntinhos",
          "Disfarçando",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "Sempre que viajamos ou estamos juntos, o quê meu relógio indica?",
        options: [
          "Estresse alto",
          "Nervoso",
          "Relaxado",
          "Taquicardia",
        ],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        text: "O fim de semana em Tupanatinga serviu principalmente para:",
        options: [
          "Conhecer a cidade",
          "Conhecer a família",
          "Conhecer melhor você",
          "Todas as alternativas",
        ],
        correctOptionIndex: 3,
      ),
    ];
  }

}
