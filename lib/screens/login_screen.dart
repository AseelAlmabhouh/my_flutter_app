import 'package:flutter/material.dart';
import 'package:ui_training_app/widgets/app_text_feild.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  late TextEditingController _emailTextController;
  late TextEditingController _passwordTextController;
  String? emailErrorText;
  String? passwordErrorText;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailTextController = TextEditingController();
    _passwordTextController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'LOGIN',
          style: TextStyle(
            fontFamily: 'Amiri',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back ..',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                // fontFamily: 'Amiri',
              ),
            ),
            const Text(
              'Enter email & password',
              style: TextStyle(
                fontFamily: 'Amiri',
                color: Colors.grey,
                fontSize: 20,
                // fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            AppTextField(
              textEditingController: _emailTextController,
              hint: 'Email',
              prefixIcon: Icons.email,
              textInputType: TextInputType.emailAddress,
              textError: emailErrorText,
            ),
            const SizedBox(
              height: 15,
            ),
            AppTextField(
              textEditingController: _passwordTextController,
              prefixIcon: Icons.lock,
              hint: 'Password',
              obscureText: true,
              textInputType: TextInputType.text,
              textError: passwordErrorText,
            ),
            const SizedBox(
              height: 25,
            ),
            ElevatedButton(
              onPressed: () {
                performLogin();
              },
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  )),
              child: const Text('LOGIN'),
            ),
          ],
        ),
      ),
    );
  }

  void performLogin() {
    if (checkData()) {
      login();
    }
  }

  bool checkData() {
    if (_emailTextController.text.isNotEmpty &&
        _passwordTextController.text.isNotEmpty) {
      checkerrors();
      return true;
    }
    checkerrors();
    showMessage(message: 'Enter required fields!', error: true);
    return false;
  }

  void checkerrors() {
    setState(() {
      emailErrorText =
          _emailTextController.text.isEmpty ? 'Enter email address' : null;
      passwordErrorText =
          _passwordTextController.text.isEmpty ? 'Enter password' : null;
    });
  }

  void login() {
    showMessage(message: 'Logged in successfully');
    Future.delayed(const Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, '/main_screen');
    });
  }

  void showMessage({required String message, bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red : Colors.green,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsetsDirectional.only(
          start: 30,
          bottom: 30,
          end: 30,
        ),
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
      ),
    );
  }
}
