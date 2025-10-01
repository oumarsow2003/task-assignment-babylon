import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.userId});
  final String userId;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _fullName;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final user = FirebaseAuth.instance.currentUser;
    final immediateName = user?.displayName?.trim();
    if (immediateName != null && immediateName.isNotEmpty) {
      setState(() {
        _fullName = immediateName;
        _loading = false;
      });
      return;
    }

    try {
      final name = await AuthService.instance.getFullName(widget.userId);
      if (!mounted) return;
      setState(() {
        _fullName = (name == null || name.trim().isEmpty) ? 'There' : name.trim();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _fullName = 'There';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = _loading
        ? 'Loading...'
        : "Hey, ${_fullName!}! You're successfully logged in.";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async => AuthService.instance.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
