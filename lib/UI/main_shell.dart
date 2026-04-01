import 'shared/ssss_coded_page.dart';
import 'package:flutter/material.dart';

import '../bottom_nav/bottom_nav.dart';
import 'pages/mail_page.dart';
import 'pages/notifications_page.dart';
import 'pages/settings_page.dart';
import 'pages/tasks_page.dart';

/// Order matches [BottomNavBar] tabs: settings, notifications, mail, tasks, home.
/// Default index [BottomNavTab.home] (4).
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 4});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;

  static const _pages = <Widget>[
    SettingsPage(),
    NotificationsPage(),
    MailPage(),
    TasksPage(),
    SsssCodedPage(),
  ];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, _pages.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: _pages,
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: _index,
          onChanged: (i) => setState(() => _index = i),
        ),
      ),
    );
  }
}
