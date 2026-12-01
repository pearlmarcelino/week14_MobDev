import 'package:material_ui/material_ui.dart';

import 'screens/classsDetail.dart';
import 'screens/todayScreen.dart';
import 'theme/theme.dart';

const String previewScreen = String.fromEnvironment(
  'SCREEN',
  defaultValue: 'today', // Change to 'today' to preview the TodayScreen
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Class Schedule',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: previewScreen == 'detail'
          ? const ClassDetailScreen()
          : const TodayScreen(),
    );
  }
}
