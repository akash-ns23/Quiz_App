# QuizUp — InternCircle Project 05

A polished Flutter multiple-choice quiz app built for the InternCircle App Development Project 05 learner guide.

## Features

- Ten multiple-choice questions about Flutter and Dart
- A reusable `Question` model and a separate question list
- Four answer choices per question
- Progress indicator and question counter
- Immediate correct/wrong feedback with green and red answer states
- Explanation after an answer is selected
- Prevents repeated taps and double scoring
- Final score out of ten, accuracy percentage, and performance message
- Try again / restart flow that resets all quiz state
- Responsive Material 3 interface

## Run in DartPad (no Flutter installation)

1. Extract this ZIP file.
2. Open [DartPad](https://dartpad.dev/).
3. Choose **Flutter** mode (not Dart mode).
4. Open `lib/main.dart` from this folder in a text editor.
5. Copy the entire contents of `lib/main.dart`.
6. In DartPad, replace the starter code with the copied code.
7. Click **Run** and wait for the app to appear.
8. Answer all ten questions, check the feedback and results, then press **Try again** to verify the reset.

This app uses only Flutter's built-in Material library and does not require external packages or assets.

## Run locally with Flutter

If Flutter is installed, open a terminal in this project folder and run:

```bash
flutter pub get
flutter run
```

## Project structure

```text
InternCircle_Project_05_Quiz_App/
├── lib/
│   └── main.dart
├── README.md
├── pubspec.yaml
└── .gitignore
```

## Validation checklist

- [x] Ten questions with four options and a correct answer index
- [x] Accurate score tracking
- [x] Correct answers highlighted green
- [x] Incorrect selections highlighted red and the correct answer shown green
- [x] Further answer taps disabled after selection
- [x] Next button and progress indicator
- [x] Results screen with score out of ten
- [x] Restart resets question index, score, and selection

## Submission items

The learner guide requests a DartPad link, screenshots of a question and the results screen, and the list of questions. Test all-correct, all-wrong, and mixed-answer runs before submitting. Share your DartPad project link and supporting screenshots through the InternCircle submission page.
