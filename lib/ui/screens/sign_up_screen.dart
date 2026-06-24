import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:my_task_manager/data/services/api_caller.dart';
import 'package:my_task_manager/ui/widgets/screen_background.dart';

import '../../data/utils/urls.dart';
import '../widgets/snack_bar_massage.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign_up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNamelController = TextEditingController();
  TextEditingController _cityController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _signInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 82),
                  Text(
                    'Join With Us',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _firstNameController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'First Name'),
                    validator: (String? value) {
                      if(value?.trim().isEmpty ?? true) {
                        return 'enter first name';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _lastNamelController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'Last Name'),
                    validator: (String? value) {
                      if(value?.trim().isEmpty ?? true) {
                        return 'enter last name';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _emailController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? value) {
                      String inputText = value ?? '';
                      if(EmailValidator.validate(inputText) == false) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'PassWord'),
                    validator: (String? value) {
                      if((value?.length ?? 0) <= 6) {
                        return 'enter a password more than 6 characters';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _phoneController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'phone'),
                    validator: (String? value) {
                      if((value?.length ?? 0) <= 6) {
                        return 'phone number';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _cityController,
                    decoration: InputDecoration(hintText: 'city'),
                    validator: (String? value) {
                      if(value?.trim().isEmpty ?? true) {
                        return 'enter city';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 16),
                  Visibility(
                    visible: _signInProgress == false,
                    replacement: Center(
                      child: CircularProgressIndicator(),
                    ),
                    child: FilledButton(
                      onPressed: _onTapSubmitButton,
                      child: Icon(Icons.arrow_circle_right_outlined),
                    ),
                  ),
                  const SizedBox(height: 36),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black),
                        text: "Already have an account?",
                        children: [TextSpan(text: "Login",
                          style: TextStyle(color: Colors.green),
                          recognizer: TapGestureRecognizer()..onTap = _onTapLoginButton,
                        )],
                      ),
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

  void _onTapSubmitButton(){
    if(_formKey.currentState!.validate()){
      _signUp();
    }
  }

  Future<void> _signUp() async{
    _signInProgress = true;
    setState(() {});
    Map<String, dynamic> requestBody = {
      "first_name":_firstNameController.text.trim(),
      "last_name":_lastNamelController.text.trim(),
      "email":_emailController.text.trim(),
      "password":_passwordController.text,
      "phone":_phoneController.text,
      "city":_cityController.text.trim(),


    };

    final ApiResponse response = await ApiCaller.postRequest(
        url: Urls.registerUrl,
        body: requestBody
    );

    if (!mounted) {
      return;
    }

    _signInProgress = false;
    setState(() {});

    if (response.isSuccess) {
      _clearTextFields();
      showSnackBarMassage(context, 'Register Success. Please login');
    }else {
      showSnackBarMassage(context, response.errorMassage!);
    }
  }


  void _onTapLoginButton(){
    Navigator.pop(context);
  }

  void _clearTextFields() {
    _firstNameController.clear();
    _lastNamelController.clear();
    _emailController.clear();
    _passwordController.clear();
    _phoneController.clear();
    _cityController.clear();

  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNamelController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    super.dispose();
  }
}
