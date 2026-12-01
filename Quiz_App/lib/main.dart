import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizUp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6558F5),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        fontFamily: 'Roboto',
      ),
      home: const QuizPage(),
    );
  }
}

class Question {
  final String category;
  final String text;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const Question({
    required this.category,
    required this.text,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

const List<Question> questions = [
  Question(
    category: 'Flutter Basics',
    text: 'Which programming language is used to build Flutter apps?',
    options: ['Java', 'Dart', 'Kotlin', 'Swift'],
    answerIndex: 1,
    explanation: 'Flutter apps are primarily written in Dart.',
  ),
  Question(
    category: 'Flutter Basics',
    text: 'In Flutter, what is the user interface built from?',
    options: ['Widgets', 'Activities', 'Scripts', 'Tables'],
    answerIndex: 0,
    explanation: 'Flutter composes interfaces from reusable widgets.',
  ),
  Question(
    category: 'Widgets',
    text: 'Which widget arranges its children vertically?',
    options: ['Row', 'Stack', 'Column', 'Wrap'],
    answerIndex: 2,
    explanation: 'Column lays out children along a vertical axis.',
  ),
  Question(
    category: 'Widgets',
    text: 'Which widget is commonly used for a scrollable list?',
    options: ['ListView', 'Divider', 'Icon', 'Center'],
    answerIndex: 0,
    explanation: 'ListView provides a scrollable list of widgets.',
  ),
  Question(
    category: 'State',
    text: 'Which widget is designed to hold mutable UI state?',
    options: ['StatelessWidget', 'StatefulWidget', 'Container', 'Padding'],
    answerIndex: 1,
    explanation: 'A StatefulWidget works with a State object that can change.',
  ),
  Question(
    category: 'State',
    text: 'Which method tells Flutter that state has changed?',
    options: ['refreshUI()', 'update()', 'setState()', 'rebuild()'],
    answerIndex: 2,
    explanation: 'Calling setState schedules a rebuild for the changed state.',
  ),
  Question(
    category: 'Layout',
    text: 'Which widget adds empty space around its child?',
    options: ['Padding', 'Scaffold', 'Text', 'MaterialApp'],
    answerIndex: 0,
    explanation: 'Padding inserts space around the child widget.',
  ),
  Question(
    category: 'Material Design',
    text: 'Which widget provides the basic visual structure of a page?',
    options: ['Scaffold', 'Navigator', 'FutureBuilder', 'GestureDetector'],
    answerIndex: 0,
    explanation: 'Scaffold provides common page structure such as an app bar and body.',
  ),
  Question(
    category: 'Navigation',
    text: 'Which Flutter class is commonly used to move between screens?',
    options: ['Navigator', 'Formatter', 'Builder', 'Controller'],
    answerIndex: 0,
    explanation: 'Navigator manages a stack of routes or screens.',
  ),
  Question(
    category: 'Dart',
    text: 'Which keyword declares a value that cannot be reassigned?',
    options: ['var', 'dynamic', 'final', 'late var'],
    answerIndex: 2,
    explanation: 'A final variable can be assigned once and cannot be reassigned.',
  ),
];

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int? selected;
  bool get isFinished => index >= questions.length;

  void chooseAnswer(int optionIndex) {
    if (selected != null) return;
    setState(() {
      selected = optionIndex;
      if (optionIndex == questions[index].answerIndex) score++;
    });
  }

  void goToNext() {
    if (selected == null) return;
    setState(() {
      index++;
      selected = null;
    });
  }

  void restartQuiz() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: isFinished ? _buildResults() : _buildQuestion(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion() {
    final question = questions[index];
    final answered = selected != null;
    final progress = (index + (answered ? 1 : 0)) / questions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFE9E6FF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.bolt_rounded,
                  color: Color(0xFF6558F5), size: 27),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('QUIZUP',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        fontSize: 15,
                      )),
                  SizedBox(height: 2),
                  Text('Learn something new',
                      style: TextStyle(color: Color(0xFF777B8A), fontSize: 12)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text('${index + 1} / ${questions.length}',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 28),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: const Color(0xFFE6E8F0),
            valueColor:
                const AlwaysStoppedAnimation<Color>(Color(0xFF6558F5)),
          ),
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFE9E6FF),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(question.category.toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF5144D6),
                fontWeight: FontWeight.w800,
                fontSize: 11,
                letterSpacing: 1,
              )),
        ),
        const SizedBox(height: 14),
        Text(
          question.text,
          style: const TextStyle(
            fontSize: 27,
            height: 1.25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF202238),
          ),
        ),
        const SizedBox(height: 10),
        const Text('Choose the best answer below.',
            style: TextStyle(color: Color(0xFF777B8A), fontSize: 14)),
        const SizedBox(height: 22),
        Expanded(
          child: ListView.separated(
            itemCount: question.options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 11),
            itemBuilder: (context, optionIndex) {
              final isCorrect = optionIndex == question.answerIndex;
              final isSelected = optionIndex == selected;
              Color borderColor = const Color(0xFFE5E7EF);
              Color background = Colors.white;
              Color iconColor = const Color(0xFF777B8A);
              IconData icon = Icons.circle_outlined;

              if (answered && isCorrect) {
                borderColor = const Color(0xFF21A675);
                background = const Color(0xFFE6F8F0);
                iconColor = const Color(0xFF16845C);
                icon = Icons.check_circle_rounded;
              } else if (answered && isSelected && !isCorrect) {
                borderColor = const Color(0xFFE45464);
                background = const Color(0xFFFFEAED);
                iconColor = const Color(0xFFD43F50);
                icon = Icons.cancel_rounded;
              } else if (isSelected) {
                borderColor = const Color(0xFF6558F5);
                iconColor = const Color(0xFF6558F5);
              }

              return Material(
                color: background,
                borderRadius: BorderRadius.circular(17),
                child: InkWell(
                  borderRadius: BorderRadius.circular(17),
                  onTap: answered ? null : () => chooseAnswer(optionIndex),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 62),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      border: Border.all(color: borderColor, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: answered && (isCorrect || isSelected)
                                ? Colors.white
                                : const Color(0xFFF0F1F7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            String.fromCharCode(65 + optionIndex),
                            style: TextStyle(
                              color: iconColor,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Text(
                            question.options[optionIndex],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF292B40),
                            ),
                          ),
                        ),
                        if (answered && (isCorrect || isSelected))
                          Icon(icon, color: iconColor, size: 21)
                        else
                          Icon(Icons.arrow_forward_ios_rounded,
                              size: 14, color: iconColor),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (answered) ...[
          Container(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(top: 12, bottom: 12),
            decoration: BoxDecoration(
              color: selected == question.answerIndex
                  ? const Color(0xFFE6F8F0)
                  : const Color(0xFFFFF4E5),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  selected == question.answerIndex
                      ? Icons.check_circle_rounded
                      : Icons.lightbulb_rounded,
                  color: selected == question.answerIndex
                      ? const Color(0xFF16845C)
                      : const Color(0xFFB97716),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selected == question.answerIndex
                            ? 'Correct answer!'
                            : 'Not quite — keep learning!',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Text(question.explanation,
                          style: const TextStyle(
                              color: Color(0xFF5D6070), height: 1.35)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        SizedBox(
          height: 54,
          child: ElevatedButton(
            onPressed: answered ? goToNext : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6558F5),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(0xFFE0E1EA),
              disabledForegroundColor: const Color(0xFF9295A5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(index == questions.length - 1 ? 'View results' : 'Next question',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(width: 9),
                const Icon(Icons.arrow_forward_rounded, size: 19),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text('$score correct so far',
              style: const TextStyle(
                  color: Color(0xFF777B8A),
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildResults() {
    final percentage = (score / questions.length * 100).round();
    final message = percentage >= 80
        ? 'Outstanding work!'
        : percentage >= 50
            ? 'Nice effort!'
            : 'Every attempt helps you grow.';
    final icon = percentage >= 80
        ? Icons.emoji_events_rounded
        : percentage >= 50
            ? Icons.workspace_premium_rounded
            : Icons.school_rounded;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 104,
          height: 104,
          decoration: BoxDecoration(
            color: const Color(0xFFE9E6FF),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Icon(icon, size: 55, color: const Color(0xFF6558F5)),
        ),
        const SizedBox(height: 25),
        const Text('QUIZ COMPLETED',
            style: TextStyle(
              color: Color(0xFF6558F5),
              letterSpacing: 2,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            )),
        const SizedBox(height: 12),
        Text(message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: Color(0xFF202238),
            )),
        const SizedBox(height: 10),
        const Text('You have finished all 10 questions.',
            style: TextStyle(color: Color(0xFF777B8A), fontSize: 15)),
        const SizedBox(height: 28),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0xFFE8E9F1)),
          ),
          child: Column(
            children: [
              Text('$score',
                  style: const TextStyle(
                    fontSize: 58,
                    height: 1.1,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF6558F5),
                  )),
              const Text('OUT OF 10',
                  style: TextStyle(
                    color: Color(0xFF777B8A),
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 22),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: score / questions.length,
                  minHeight: 10,
                  backgroundColor: const Color(0xFFE9EAF2),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF6558F5)),
                ),
              ),
              const SizedBox(height: 13),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Accuracy',
                      style: TextStyle(color: Color(0xFF777B8A))),
                  Text('$percentage%',
                      style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF292B40))),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: restartQuiz,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Try again',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6558F5),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17)),
              elevation: 0,
            ),
          ),
        ),
        const SizedBox(height: 14),
        TextButton.icon(
          onPressed: restartQuiz,
          icon: const Icon(Icons.replay_rounded, size: 18),
          label: const Text('Restart from question one'),
          style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF6558F5)),
        ),
      ],
    );
  }
}
