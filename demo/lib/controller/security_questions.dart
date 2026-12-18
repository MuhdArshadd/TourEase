import '../demo_data.dart';

class SecurityController {
  Future<List<Map<String, dynamic>>> fetchSecurityQuestions() async =>
      demoQuestions;
}
