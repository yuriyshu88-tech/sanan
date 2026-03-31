class PuzzleStatement {
  final String name;
  final String text;
  PuzzleStatement({required this.name, required this.text});
  factory PuzzleStatement.fromJson(Map<String, dynamic> j) =>
      PuzzleStatement(name: j['name'], text: j['text']);
}

class PuzzleCase {
  final int id;
  final String difficulty;
  final String title;
  final String background;
  final List<String> knownFacts;
  final List<PuzzleStatement> statements;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  PuzzleCase({
    required this.id,
    required this.difficulty,
    required this.title,
    required this.background,
    required this.knownFacts,
    required this.statements,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory PuzzleCase.fromJson(Map<String, dynamic> j) => PuzzleCase(
        id: j['id'],
        difficulty: j['difficulty'],
        title: j['title'],
        background: j['background'],
        knownFacts: List<String>.from(j['known_facts']),
        statements: (j['statements'] as List)
            .map((s) => PuzzleStatement.fromJson(s))
            .toList(),
        question: j['question'],
        options: List<String>.from(j['options']),
        answerIndex: j['answer_index'],
        explanation: j['explanation'],
      );
}
