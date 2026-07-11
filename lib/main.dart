import 'package:fit_bite_ai/common/app_colors.dart';
import 'package:fit_bite_ai/common/widgets/app_navigation_bar.dart';
import 'package:fit_bite_ai/pages/history/history_screen.dart';
import 'package:fit_bite_ai/pages/home/home_screen.dart';
import 'package:fit_bite_ai/pages/profile/my_profile_screen.dart';
import 'package:fit_bite_ai/pages/progress/progress_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Scanner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: AppColors.textWhite,
        scaffoldBackgroundColor: AppColors.textBlack,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.textBlack,
          elevation: 0,
        ),
      ),
      home: const RootPage(),
    );
  }
}

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ProgressScreen(),
    HistoryScreen(),
    MyProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: AppNavigationBar(
        initialIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}