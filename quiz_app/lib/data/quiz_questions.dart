import '../models/question.dart';

final List<Question> quizQuestions = [
  const Question(
    text: 'ما هي عاصمة مصر؟',
    options: ['الإسكندرية', 'القاهرة', 'الأقصر', 'أسوان'],
    correctIndex: 1,
  ),
  const Question(
    text: 'كم عدد أيام الأسبوع؟',
    options: ['5', '6', '7', '8'],
    correctIndex: 2,
  ),
  const Question(
    text: 'ما هي لغة البرمجة المستخدمة في بناء تطبيقات Flutter؟',
    options: ['Kotlin', 'Swift', 'Dart', 'Java'],
    correctIndex: 2,
  ),
  const Question(
    text: 'ما هو أكبر كوكب في المجموعة الشمسية؟',
    options: ['الأرض', 'المريخ', 'المشتري', 'زحل'],
    correctIndex: 2,
  ),
  const Question(
    text: 'ما ناتج 9 × 7؟',
    options: ['56', '63', '72', '49'],
    correctIndex: 1,
  ),
];
