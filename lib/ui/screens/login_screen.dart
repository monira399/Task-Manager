import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:my_task_manager/data/models/user_model.dart';
import 'package:my_task_manager/data/services/api_caller.dart';
import 'package:my_task_manager/data/utils/urls.dart';
import 'package:my_task_manager/ui/controllers/auth_controller.dart';
import 'package:my_task_manager/ui/screens/main_nav_bar_holder.dart';
import 'package:my_task_manager/ui/screens/sign_up_screen.dart';
import 'package:my_task_manager/ui/widgets/screen_background.dart';
import 'package:my_task_manager/ui/widgets/snack_bar_massage.dart';

import '../widgets/centered_progress_indicator.dart';
import 'forgot_password_verify_email_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String name = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _loginProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 82),
                  Text(
                    'Get Started With',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? value){
                      String inputText = value ?? '';
                      if(EmailValidator.validate(inputText) == false){
                        return 'Enter valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(hintText: 'PassWord'),
                    validator: (String? value) {
                     if((value?.length ?? 0) <= 6 ){
                       return 'Enter a password more than 6 character';
                     }
                     return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Visibility(
                    visible: _loginProgress == false,
                    replacement: CenterProgressIndicator(),
                    child: FilledButton(
                      onPressed: _onTapLoginButton,
                      child: Icon(Icons.arrow_circle_right_outlined),
                    ),
                  ),
                  const SizedBox(height: 36),
                  Center(
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: _onTapForgotPasswordButton,
                          child: Text(
                            'Forgot Password',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.black),
                            text: "Don't have an account?",
                            children: [
                              TextSpan(
                                text: "Sign Up",
                                style: TextStyle(color: Colors.green),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = _onTapSignUpButton,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignUpButton() {
    Navigator.pushNamed(
      context,
    SignUpScreen.name,
    );
  }

  void _onTapLoginButton() {
    if(_formKey.currentState!.validate()) {
      _login();
    }
  }

  Future<void> _login () async {
    setState(() {
      _loginProgress = true;
    });
    Map<String, dynamic> requestBody = {
      "email":_emailController.text.trim(),
      "password":_passwordController.text,
    };

    final ApiResponse response = await ApiCaller.postRequest(
        url: Urls.loginUrl,
        body: requestBody);

    if (!mounted) {
      return;
    }

    setState(() {
      _loginProgress = false;
    });

    if(response.isSuccess && response.responseData['status'] == 'success') {

      print('1. Login success');

      UserModel model = UserModel.fromJson(
        response.responseData['data']['user']
      );
      print('2. Model created');

      String accessToken =
          response.responseData['data']['token'];
          
          print('3. Token: $accessToken');
          
      try {
        await AuthController.saveUserData(model, accessToken);

        print('saveUserData completed');

        Navigator.pushNamedAndRemoveUntil(
          context,
          MainNavBarHolder.name,
          (route) => false,
        );
      } catch (e) {
        print('Error: $e');
      }
    }else {
      showSnackBarMassage(context, response.errorMassage ?? 'Something went wrong');
    }
  }




  void _onTapForgotPasswordButton() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ForgotPasswordScreen()),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
