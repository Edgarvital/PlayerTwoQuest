import 'dart:math';
import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../repository/questions_repository.dart';
import '../ui/widgets/character_scene_widget.dart';
import '../utils/audio_manager.dart';

class GameProvider extends ChangeNotifier {
  int _currentPhase = 1;
  int _correctAnswersInPhase = 0;
  final int _requiredAnswersToAdvance = 3;

  late QuestionModel _currentQuestion;
  CharacterState _characterState = CharacterState.neutral;

  bool _isInteractionLocked = false;

  bool _showingTransition = false;
  String _transitionMessage = '';

  List<QuestionModel> _availableQuestions = [];

  int get currentPhase => _currentPhase;
  int get correctAnswersInPhase => _correctAnswersInPhase;
  int get requiredAnswersToAdvance => _requiredAnswersToAdvance;
  QuestionModel get currentQuestion => _currentQuestion;
  CharacterState get characterState => _characterState;
  bool get isInteractionLocked => _isInteractionLocked;

  bool get showingTransition => _showingTransition;
  String get transitionMessage => _transitionMessage;

  void initGame() {
    _currentPhase = 1;
    _correctAnswersInPhase = 0;
    _characterState = CharacterState.neutral;
    _isInteractionLocked = false;
    _showingTransition = false;

    _refreshQuestionsForCurrentPhase();
    _loadNextQuestion();
  }

  void _refreshQuestionsForCurrentPhase() {
    switch (_currentPhase) {
      case 1:
        _availableQuestions = QuestionsRepository.getPhase1Questions();
        break;
      case 2:
        _availableQuestions = QuestionsRepository.getPhase2Questions();
        break;
      case 3:
        _availableQuestions = QuestionsRepository.getPhase3Questions();
        break;
      case 4:
        _availableQuestions = QuestionsRepository.getPhase4Questions();
        break;
      default:
        _availableQuestions = QuestionsRepository.getPhase1Questions();
    }
  }

  void _loadNextQuestion() {
    if (_availableQuestions.isEmpty) {
      _refreshQuestionsForCurrentPhase();
    }

    final random = Random();
    final index = random.nextInt(_availableQuestions.length);
    _currentQuestion = _availableQuestions[index];
    _availableQuestions.removeAt(index);
    _isInteractionLocked = false;
    notifyListeners();
  }

  void handleAnswerInteraction(bool isCorrect) {
    _isInteractionLocked = true;
    if (isCorrect) {
      AudioManager().playSFX('click_up.wav');
      _characterState = CharacterState.correct;
    } else {
      AudioManager().playSFX('click_down.wav');
      _characterState = CharacterState.wrong;
    }
    notifyListeners();
  }

  void resetCharacterState() {
    _characterState = CharacterState.neutral;
    notifyListeners();
  }

  bool onAnimationComplete(bool wasCorrect) {
    if (!wasCorrect) {
      _isInteractionLocked = false;
      _loadNextQuestion();
      return false;
    }

    _correctAnswersInPhase++;

    if (_correctAnswersInPhase >= _requiredAnswersToAdvance) {
      _setupTransitionMessage();
      _showingTransition = true;
      notifyListeners();
      return false;
    } else {
      _loadNextQuestion();
      return false;
    }
  }

  void _setupTransitionMessage() {
    switch (_currentPhase) {
      case 1:
        _transitionMessage = "Achei que não ia dar em nada,\nmas uma viagem estava por vir...";
        break;
      case 2:
        _transitionMessage = "E me perderia com você\npor mais infinitas vezes...";
        break;
      case 3:
        _transitionMessage = "Amigos, né?\nAmigos...";
        break;
      case 4:
        _transitionMessage = "Acho que aqui já não éramos\nmais amigos...";
        break;
    }
  }

  bool proceedToNextLevel() {
    _showingTransition = false;

    if (_currentPhase >= 4) {
      return true;
    }

    _currentPhase++;
    _correctAnswersInPhase = 0;
    _refreshQuestionsForCurrentPhase();
    _loadNextQuestion();

    notifyListeners();
    return false;
  }
}