##Flutter Task Manager Test
##Run
flutter pub get
flutter run
##Flutter Version
Flutter 3.44.2
Dart 3.12.2
##Architecture
The project is organized using a feature-based structure to keep related pages, widgets, and state management logic together.
•	Reusable widgets were extracted into separate files.
•	Application theme is managed centrally using ThemeData and Google Fonts.
•	Provider is used for simple and maintainable state management.
State management is implemented using Provider.
Main modules:
lib/
├── core/
│   └── theme/
│
├── features/
│   ├── dashboard/
│   └── assistant/
│
└── main.dart

##Packages
provider
google_fonts  has used because of using Vaziri font for Persian texts. 
 
##Screenshots
-Dashboard – 1	Dashboard - 2
-Assistant Welcome
-Project Selection 
-Select a Person 
-Select a Task
-Loading Page 

##NOTE
A Flutter SDK update issue caused a warning in flutter doctor. Since resolving the environment configuration would require additional time and was not blocking development, it was deferred to keep the focus on completing the assignment implementation.


