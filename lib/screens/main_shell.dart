import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../widgets/bottom_nav_shell.dart';
import '../widgets/placeholder_sheet.dart';
import 'home_screen.dart';
import 'issued_documents_screen.dart';
import 'menu_screen.dart';
import 'search_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentTab = 0;

  void _openUmang() {
    showFillerReplicaPlaceholder(
      context,
      title: 'UMANG',
      subtitle:
          'Exact replica UMANG services panel will be built once you share its screenshot.',
      assetPath: 'assets/utilities/util_umang.png',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.storage,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: _currentTab,
            children: [
              HomeScreen(
                storage: widget.storage,
                onSeeAllIssued: () => setState(() => _currentTab = 2),
                onOpenUmang: _openUmang,
              ),
              SearchScreen(storage: widget.storage),
              IssuedDocumentsScreen(storage: widget.storage),
              MenuScreen(storage: widget.storage),
            ],
          ),
          bottomNavigationBar: DigiLockerBottomNav(
            currentIndex: _currentTab,
            onSelectTab: (idx) => setState(() => _currentTab = idx),
            onTapUmang: _openUmang,
          ),
        );
      },
    );
  }
}
