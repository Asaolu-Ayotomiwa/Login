import 'package:flutter/material.dart';
import 'package:login/components/my_button.dart';
import 'package:login/components/my_textfield.dart';
import 'package:login/components/square_title.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  // text editing controller
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // sign user in method
  void signInUser() {}

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  get passwordController => null;

  get usernameController => null;

  get signInUser => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[300],
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 50,
                  ),
                  // login
                  const Icon(
                    Icons.lock,
                    size: 100,
                  ),
                    
                  SizedBox(
                    height: 50,
                  ),
                    
                  // welcome back
                  Text(
                    'Welcome back, you\'ve been missed',
                    style: TextStyle(color: Colors.grey[600], fontSize: 15),
                  ),
                    
                  SizedBox(
                    height: 25,
                  ),
                    
                  //username textfield
                  MyTextfield(
                    controller: usernameController,
                    hintText: 'Username',
                    obscureText: false,
                  ),
                    
                  SizedBox(
                    height: 25,
                  ),
                    
                  // password textfield
                  MyTextfield(
                    controller: passwordController,
                    hintText: 'Password',
                    obscureText: true,
                  ),
                    
                  const SizedBox(
                    height: 10,
                  ),
                    
                  // forgot password?
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Forgot passsword?',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                    
                  const SizedBox(
                    height: 10,
                  ),
                    
                  // sign in button
                  MyButton(
                    onTap: signInUser,
                  ),
                    
                  const SizedBox(
                    height: 50,
                  ),
                    
                  // or continue with
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            thickness: 0.5,
                            color: Colors.grey[500],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text('Or continue with'),
                        ),
                        Expanded(
                          child: Divider(
                            thickness: 0.5,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                    
                  const SizedBox(
                    height: 50,
                  ),
                    
                  // google + apple sign in button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SquareTitle(imagepath: 'lib/images/google.png'),
                      const SizedBox(
                        width: 30,
                      ),
                      SquareTitle(imagepath: 'lib/images/apple.png'),
                    ],
                  ),
                    
                  const SizedBox(
                    height: 20,
                  ),
                    
                  // not a member? register now
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Not a Member?'),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(
                        'Register Now!!!',
                        style: TextStyle(color: Colors.blue[700]),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
  }
}
