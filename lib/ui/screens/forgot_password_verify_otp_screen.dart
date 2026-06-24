import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:my_task_manager/ui/screens/login_screen.dart';
import 'package:my_task_manager/ui/screens/reset_password_screen.dart';
import 'package:my_task_manager/ui/widgets/screen_background.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ForgotPasswordOtpVerifyScreen extends StatefulWidget {
  const ForgotPasswordOtpVerifyScreen({super.key});

  @override
  State<ForgotPasswordOtpVerifyScreen> createState() => _ForgotPasswordOtpVerifyScreenState();
}

class _ForgotPasswordOtpVerifyScreenState extends State<ForgotPasswordOtpVerifyScreen> {
  TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
                    'Enter Your Otp ',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 4,),
                  Text(
                    'A 6 digits otp has been sent to your email address',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey
                    ),
                  ),
                  const SizedBox(height: 24),
                  PinCodeTextField(
                    length: 6,
                    obscureText: false,
                    animationType: AnimationType.fade,
                    keyboardType: TextInputType.number ,
                    pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 40,
                        activeFillColor: Colors.white,
                        selectedFillColor: Colors.pink,
                        selectedColor: Colors.purple
                    ),
                    animationDuration: Duration(milliseconds: 300),
                    backgroundColor: Colors.transparent,
                    controller: _otpController,
                    appContext: context,
                  ),

                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _onTapVerifyButton,
                    child:Text('Verify'),
                  ),
                  const SizedBox(height: 36),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black),
                        text: "Don't have an account?",
                        children: [TextSpan(text: "Sign Up",
                        style: TextStyle(color: Colors.green),
                        recognizer: TapGestureRecognizer()..onTap = _onTapSignUpButton,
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
  void _onTapSignUpButton(){
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen()),
        (predicate) => false);
}

  void _onTapVerifyButton() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => ResetPasswordScreen()),
          (predicate) => false,
    );
  }
  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }
}
