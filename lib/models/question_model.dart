class QuestionModel {
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  QuestionModel({
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });
}