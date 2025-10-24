import 'package:flutter/material.dart';
import 'package:login/Helper/helper_function.dart';
import 'package:login/components/my_button.dart';
import 'package:login/components/my_textfield.dart';
import 'package:login/components/square_title.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback showRegisterPage;

  const LoginPage({super.key, required this.showRegisterPage});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllers must live inside the state class
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Sign-in function
  Future<void> signInUser() async {
    // Show loading circle
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    try {
      // Attempt sign in
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // If successful, close loading dialog or navigate
      Navigator.pop(context);

      print('Login successful');
    } on FirebaseAuthException catch (e) {
      // Close loading dialog if open
      Navigator.pop(context);
      displayMessageToUser(e.code, context);

      if (e.code == 'user-not-found') {
        print('No user found for that email.');
        wrongEmailMessage();
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
        wrongPasswordMessage();
      } else {
        generalErrorMessage(e.message ?? 'Something went wrong.');
      }
    }
  }

  // // 🔐 Forgot Password Function
  // Future<void> resetPassword() async {
  //   final TextEditingController resetController = TextEditingController();
  //
  //   await showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         title: Text('Forgot Password'),
  //         content: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text('Enter your registered email to reset your password.'),
  //             SizedBox(height: 10),
  //             TextField(
  //               controller: resetController,
  //               decoration: InputDecoration(
  //                 hintText: 'Email Address',
  //                 border: OutlineInputBorder(),
  //               ),
  //             ),
  //           ],
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () async {
  //               try {
  //                 await FirebaseAuth.instance.sendPasswordResetEmail(
  //                   email: resetController.text.trim(),
  //                 );
  //                 Navigator.pop(context);
  //                 ScaffoldMessenger.of(context).showSnackBar(
  //                   SnackBar(
  //                     content: Text('Password reset email sent successfully!'),
  //                     backgroundColor: Colors.green,
  //                   ),
  //                 );
  //               } on FirebaseAuthException catch (e) {
  //                 Navigator.pop(context);
  //                 ScaffoldMessenger.of(context).showSnackBar(
  //                   SnackBar(
  //                     content: Text(e.message ?? 'Error sending reset email'),
  //                     backgroundColor: Colors.red,
  //                   ),
  //                 );
  //               }
  //             },
  //             child: Text('Send'),
  //           ),
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: Text('Cancel'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  // Wrong email message pop up
  void wrongEmailMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return const AlertDialog(
          title: Text('Incorrect Email'),
          content: Text('No user found for that email.'),
        );
      },
    );
  }

  // Wrong password message pop up
  void wrongPasswordMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return const AlertDialog(
          title: Text('Incorrect Password'),
          content: Text('The password you entered is incorrect.'),
        );
      },
    );
  }

  // General error message
  void generalErrorMessage(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Login Failed'),
          content: Text(message),
        );
      },
    );
  }

  @override
  void dispose() {
    // Always dispose controllers
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 50),
                const Icon(
                  Icons.bike_scooter_rounded,
                  size: 100,
                  color: Colors.green,
                ),
                const SizedBox(height: 50),

                Text(
                  'Login to your account',
                  style: TextStyle(color: Colors.grey[600], fontSize: 30),
                ),

                const SizedBox(height: 25),

                // Email TextField
                MyTextfield(
                  controller: emailController,
                  hintText: 'Email',
                  obscureText: false,
                ),

                const SizedBox(height: 25),

                // Password TextField
                MyTextfield(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),

                const SizedBox(height: 10),

                // forgot password button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot password?',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Sign In Button
                MyButton(
                  onTap: signInUser,
                  text: 'Sign In',
                ),

                const SizedBox(height: 50),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.lightGreen[700],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text('Or continue with'),
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.lightGreen[700],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                // Google & Apple Sign In
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SquareTitle(imagepath: 'lib/images/apple.png'),
                    SizedBox(width: 30),
                    SquareTitle(imagepath: 'lib/images/google.png'),
                  ],
                ),

                const SizedBox(height: 20),

                // Register Now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Not a Member?'),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.showRegisterPage,
                      child: Text(
                        'Sign Up Now!!!',
                        style: TextStyle(color: Colors.blue[700]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
