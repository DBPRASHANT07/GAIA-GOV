import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gaia_gov/utils/routes/route_constant.dart';
import 'package:go_router/go_router.dart';

class SplaceScreen extends StatefulWidget {
  const SplaceScreen({super.key});

  @override
  State<SplaceScreen> createState() => _SplaceScreenState();
}

class _SplaceScreenState extends State<SplaceScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () => getIsLogin());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator()),
    );
  }

  void getIsLogin() {
    context.go(
      FirebaseAuth.instance.currentUser != null
          ? AppRoutes.home
          : AppRoutes.login,
    );
  }
}
