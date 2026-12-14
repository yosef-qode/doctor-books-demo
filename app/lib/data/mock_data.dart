import 'package:flutter/material.dart';

/// Single source of mock data for the whole demo.
/// Nothing here talks to a server; it only shapes the screens.
@immutable
class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.minutes,
    required this.isFree,
    required this.summary,
    this.attachments = const <String>[],
  });

  final String id;
  final String title;
  final int minutes;
  final bool isFree;
  final String summary;
  final List<String> attachments;
}

@immutable
class Subject {
  const Subject({
    required this.id,
    required this.title,
    required this.teacher,
    required this.description,
    required this.color,
    required this.icon,
    required this.lessons,
    required this.completedLessons,
    required this.unlocked,
  });

  final String id;
  final String title;
  final String teacher;
  final String description;
  final Color color;
  final IconData icon;
  final List<Lesson> lessons;
  final int completedLessons;
  final bool unlocked;

  double get progress =>
      lessons.isEmpty ? 0 : (completedLessons / lessons.length).clamp(0.0, 1.0);

  int get totalMinutes =>
      lessons.fold<int>(0, (int sum, Lesson l) => sum + l.minutes);

  Lesson get nextLesson {
    if (completedLessons < lessons.length) return lessons[completedLessons];
    return lessons.isEmpty
        ? const Lesson(id: 'x', title: '-', minutes: 0, isFree: true, summary: '')
        : lessons.last;
  }
}

@immutable
class Student {
  const Student({
    required this.name,
    required this.phone,
    required this.email,
    required this.streakDays,
    required this.totalHours,
    required this.planName,
    required this.planEndsOn,
  });

  final String name;
  final String phone;
  final String email;
  final int streakDays;
  final double totalHours;
  final String planName;
  final String planEndsOn;

  String get initials => name.trim().isEmpty ? '؟' : name.trim().substring(0, 1);
}

@immutable
class Plan {
  const Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.period,
    required this.note,
    required this.features,
    this.highlighted = false,
  });

  final String id;
  final String name;
  final int price;
  final String period;
  final String note;
  final List<String> features;
  final bool highlighted;
}

@immutable
class QuizScore {
  const QuizScore({
    required this.subject,
    required this.title,
    required this.score,
    required this.total,
  });

  final String subject;
  final String title;
  final int score;
  final int total;

  double get ratio => total == 0 ? 0 : score / total;
}

@immutable
class DayActivity {
  const DayActivity({required this.label, required this.minutes});

  final String label;
  final int minutes;
}

class MockData {
  const MockData._();

  static const Student student = Student(
    name: 'أحمد محمود',
    phone: '0100 000 0000',
    email: 'student@example.com',
    streakDays: 6,
    totalHours: 12.5,
    planName: 'الخطة السنوية',
    planEndsOn: '3 يناير 2027',
  );

  static const List<Subject> subjects = <Subject>[
    Subject(
      id: 'physics',
      title: 'الفيزياء الحديثة',
      teacher: 'د. محمد سامي',
      description:
          'مقدمة في الفيزياء الحديثة: نظرية الكم، الإشعاع، وطبيعة الضوء. المحاضرات مسجّلة وبتفتح على طول بعد الاشتراك.',
      color: Color(0xFF6C5CE7),
      icon: Icons.science_outlined,
      completedLessons: 3,
      unlocked: true,
      lessons: <Lesson>[
        Lesson(
          id: 'phy-1',
          title: 'مقدمة في نظرية الكم',
          minutes: 42,
          isFree: true,
          summary: 'ليه الفيزياء الكلاسيكية مش كفاية؟ وأول ظهور لفكرة الكم.',
          attachments: <String>['محاضرة 1.pdf'],
        ),
        Lesson(
          id: 'phy-2',
          title: 'الإشعاع الحراري وتأثير الكهروضوئي',
          minutes: 38,
          isFree: false,
          summary: 'قانون بلانك، وشرح تأثير الكهروضوئي بالأمثلة.',
          attachments: <String>['ورقة تمارين 1.pdf'],
        ),
        Lesson(
          id: 'phy-3',
          title: 'نموذج بور للذرة',
          minutes: 45,
          isFree: false,
          summary: 'مدارات بور، أطياف الانبعاث، وحسابات الطاقة.',
        ),
        Lesson(
          id: 'phy-4',
          title: 'مبدأ عدم التأكد',
          minutes: 36,
          isFree: false,
          summary: 'هايزنبرج، وأثره على القياس في العالم الصغير.',
        ),
        Lesson(
          id: 'phy-5',
          title: 'مراجعة الوحدة الأولى',
          minutes: 51,
          isFree: false,
          summary: 'حل مسائل مختارة على الوحدة الأولى.',
        ),
      ],
    ),
    Subject(
      id: 'calculus',
      title: 'التفاضل والتكامل',
      teacher: 'د. هالة منصور',
      description:
          'النهايات، الاتصال، الاشتقاق وتطبيقاته. كورس كامل بتمارين محلولة بعد كل محاضرة.',
      color: Color(0xFF2ED3B7),
      icon: Icons.functions,
      completedLessons: 2,
      unlocked: true,
      lessons: <Lesson>[
        Lesson(
          id: 'calc-1',
          title: 'النهايات والاتصال',
          minutes: 40,
          isFree: true,
          summary: 'تعريف النهاية، النهايات من اليمين والشمال، وأمثلة محلولة.',
          attachments: <String>['ملخص النهايات.pdf'],
        ),
        Lesson(
          id: 'calc-2',
          title: 'قواعد الاشتقاق',
          minutes: 44,
          isFree: false,
          summary: 'قاعدة السلسلة، الضرب والقسمة مع تمارين.',
        ),
        Lesson(
          id: 'calc-3',
          title: 'تطبيقات الاشتقاق',
          minutes: 39,
          isFree: false,
          summary: 'القيم العظمى والصغرى ورسم المنحنيات.',
        ),
        Lesson(
          id: 'calc-4',
          title: 'التكامل غير المحدود',
          minutes: 47,
          isFree: false,
          summary: 'التكامل كعملية عكسية للاشتقاق.',
        ),
      ],
    ),
    Subject(
      id: 'organic',
      title: 'الكيمياء العضوية',
      teacher: 'د. أحمد فؤاد',
      description:
          'الهيدروكربونات، المجموعات الوظيفية، وتفاعلاتها. الشرح بالأمثلة والرسومات.',
      color: Color(0xFFFFA94D),
      icon: Icons.biotech_outlined,
      completedLessons: 0,
      unlocked: true,
      lessons: <Lesson>[
        Lesson(
          id: 'org-1',
          title: 'مقدمة في الكيمياء العضوية',
          minutes: 35,
          isFree: true,
          summary: 'الروابط في الكربون وأشكال الجزيئات.',
        ),
        Lesson(
          id: 'org-2',
          title: 'الألكانات والألكينات',
          minutes: 41,
          isFree: false,
          summary: 'التسمية، الخواص، وتفاعلات الإضافة.',
        ),
        Lesson(
          id: 'org-3',
          title: 'الكحولات والإيثرات',
          minutes: 38,
          isFree: false,
          summary: 'التحضير والتفاعلات وأمثلة من الامتحانات.',
        ),
      ],
    ),
    Subject(
      id: 'quantum',
      title: 'ميكانيكا الكم',
      teacher: 'د. سارة عادل',
      description: 'وحدة متقدمة، متاحة لمشتركي الخطة السنوية فقط.',
      color: Color(0xFFFF6B8A),
      icon: Icons.blur_on,
      completedLessons: 0,
      unlocked: false,
      lessons: <Lesson>[
        Lesson(
          id: 'qm-1',
          title: 'دالة الموجة',
          minutes: 46,
          isFree: false,
          summary: 'تفسير دالة الموجة ومعناها الإحصائي.',
        ),
        Lesson(
          id: 'qm-2',
          title: 'معادلة شرودنجر',
          minutes: 52,
          isFree: false,
          summary: 'الحلول البسيطة للمعادلة في بعد واحد.',
        ),
      ],
    ),
  ];

  static const List<Plan> plans = <Plan>[
    Plan(
      id: 'monthly',
      name: 'شهري',
      price: 149,
      period: 'شهر',
      note: 'بيتجدد تلقائيًا كل شهر',
      features: <String>[
        'كل المحاضرات المسجّلة',
        'ملفات PDF والتمارين',
        'كويزات بعد كل وحدة',
      ],
    ),
    Plan(
      id: 'yearly',
      name: 'سنوي',
      price: 1290,
      period: 'سنة',
      note: 'توفير 26% عن الشهري',
      highlighted: true,
      features: <String>[
        'كل المحاضرات + الوحدات المتقدمة',
        'ملفات PDF والتمارين',
        'كويزات وتصحيح تلقائي',
        'تحميل المحاضرات للمشاهدة أوفلاين',
      ],
    ),
  ];

  static const List<QuizScore> quizzes = <QuizScore>[
    QuizScore(
      subject: 'الفيزياء الحديثة',
      title: 'كويز الوحدة الأولى',
      score: 8,
      total: 10,
    ),
    QuizScore(
      subject: 'التفاضل والتكامل',
      title: 'كويز النهايات',
      score: 9,
      total: 10,
    ),
    QuizScore(
      subject: 'الفيزياء الحديثة',
      title: 'كويز الإشعاع',
      score: 6,
      total: 10,
    ),
  ];

  static const List<DayActivity> week = <DayActivity>[
    DayActivity(label: 'السبت', minutes: 45),
    DayActivity(label: 'الأحد', minutes: 80),
    DayActivity(label: 'الاتنين', minutes: 20),
    DayActivity(label: 'الثلاثاء', minutes: 95),
    DayActivity(label: 'الأربعاء', minutes: 60),
    DayActivity(label: 'الخميس', minutes: 0),
    DayActivity(label: 'الجمعة', minutes: 35),
  ];

  static Subject? subjectById(String id) {
    for (final Subject s in subjects) {
      if (s.id == id) return s;
    }
    return null;
  }

  static Subject? subjectOfLesson(String lessonId) {
    for (final Subject s in subjects) {
      for (final Lesson l in s.lessons) {
        if (l.id == lessonId) return s;
      }
    }
    return null;
  }

  static Lesson? lessonById(String lessonId) {
    for (final Subject s in subjects) {
      for (final Lesson l in s.lessons) {
        if (l.id == lessonId) return l;
      }
    }
    return null;
  }
}
