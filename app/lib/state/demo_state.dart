import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';

/// Which of the four demo states a data screen should show.
enum ViewStatus { loading, ready, empty, error }

/// Tiny in-memory app state. It fakes a network round trip so the
/// loading / empty / error states are real screens, not mockups.
class DemoState extends ChangeNotifier {
  DemoState._();

  static final DemoState instance = DemoState._();

  ViewStatus status = ViewStatus.loading;
  String errorMessage =
      'مش قادرين نحمّل البيانات دلوقتي. اتأكد من الاتصال وجرب تاني.';
  bool isDark = true;

  Student get student => MockData.student;
  List<Subject> get subjects => MockData.subjects;

  /// Reloads the fake data. Passing [forced] pins the screen to the empty or
  /// error state so the states can be inspected from the account tab.
  Future<void> load({ViewStatus? forced}) async {
    status = ViewStatus.loading;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (forced == ViewStatus.empty || forced == ViewStatus.error) {
      status = forced!;
    } else {
      status = ViewStatus.ready;
    }
    notifyListeners();
  }

  void setTheme(bool dark) {
    if (isDark == dark) return;
    isDark = dark;
    notifyListeners();
  }
}
