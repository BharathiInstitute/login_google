import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GoogleSignInWidget extends StatefulWidget {
  const GoogleSignInWidget({super.key});

  @override
  State<GoogleSignInWidget> createState() => _GoogleSignInWidgetState();
}

class _GoogleSignInWidgetState extends State<GoogleSignInWidget> {
  Future<void> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // Web login with popup
        GoogleAuthProvider authProvider = GoogleAuthProvider();
        await FirebaseAuth.instance.signInWithPopup(authProvider);
      } else {
        throw UnimplementedError("Only Web is supported in this example.");
      }
    } catch (e) {
      print('Error during Google Sign-In: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login Failed: $e')),
      );
    }
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (user == null) {
          return ElevatedButton(
            onPressed: signInWithGoogle,
            child: const Text('Sign in with Google'),
          );
        } else {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(user.photoURL ?? ''),
                radius: 30,
              ),
              const SizedBox(height: 10),
              Text('Name: ${user.displayName}'),
              Text('Email: ${user.email}'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: signOut,
                child: const Text('Sign Out'),
              ),
            ],
          );
        }
      },
    );
  }
}
