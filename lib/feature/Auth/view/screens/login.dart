import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:start_end_project/core/wedgit/custom_wedgit_text_form.dart';

import '../../../../core/wedgit/validator.dart';
import '../../../home/view/screen/home_screen.dart';
import '../../cubit/auth_cubit.dart';
import '../../cubit/auth_state.dart';
import 'register.dart';

class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool _obscureText = true;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/image/pexels-falcon-10256262.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.2),
                  BlendMode.dstATop,
                ),
              ),
              gradient: LinearGradient(
                colors: [Color(0xFF42A5F5).withOpacity(0.7), Color(0xFFFFCA28).withOpacity(0.4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Card(
                elevation: 20,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                color: Colors.white.withOpacity(0.15),
                shadowColor: Colors.black26,
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Welcome to LapEliteHub',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1976D2),
                            shadows: [
                              Shadow(
                                color: Colors.black38,
                                offset: Offset(4, 4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),
                        Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 10,
                                offset: Offset(0, 6),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [Colors.white.withOpacity(0.4), Colors.white.withOpacity(0.1)],
                            ),
                          ),
                          child: CustomWedgitTextForm(
                            validator: (value) {
                              return MyValidators.emailValidator(value);
                            },
                            controller: email,
                            hintText: 'Enter your Email',
                            label: 'Email',
                            prefixIcon: Icons.email,
                            obscureText: false,
                            labelText: 'email',
                            Data: Icons.email,
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 10,
                                offset: Offset(0, 6),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [Colors.white.withOpacity(0.4), Colors.white.withOpacity(0.1)],
                            ),
                          ),
                          child: PasswordCustomWidgetTextForm(
                            validator: (value) {
                              return MyValidators.passwordValidator(value);
                            },
                            controller: password,
                            label: 'Password',
                            hintText: 'Enter your Password',
                            prefixIcon: Icons.lock,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: _obscureText,
                            onVisibilityToggle: () {
                              _obscureText = !_obscureText;
                            },
                          ),
                        ),
                        SizedBox(height: 35),
                        GestureDetector(
                          onTapDown: (_) {},
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 150),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFF1976D2).withOpacity(0.4),
                                  spreadRadius: 2,
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                              ],
                              gradient: LinearGradient(
                                colors: [Color(0xFF1976D2).withOpacity(0.8), Color(0xFF42A5F5).withOpacity(0.6)],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: BlocConsumer<AuthCubit, AuthState>(
                              listener: (context, state) {
                                if (state is AuthLoginSuccessState) {
                                  if (state.data['status'] == 'success') {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        backgroundColor: Colors.green,
                                        content: Text('Login Success'),
                                      ),
                                    );
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => Home()),
                                    );
                                  }
                                  if (state.data['status'] == 'error') {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text(state.data['message']),
                                      ),
                                    );
                                  }
                                }
                              },
                              builder: (context, state) {
                                return ElevatedButton(
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      AuthCubit.get(context)
                                          .loginCubit(email: email.text, password: password.text);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 50,
                                      vertical: 18,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  // if (state is AutLoginLLoadingState)CircularProgressIndicator(),
                                  child: Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 22,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => register()),
                            );
                          },
                          child: Text(
                            "Don't have an account? Sign up",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              foreground: Paint()
                                ..shader = LinearGradient(
                                  colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
                                ).createShader(Rect.fromLTWH(0, 0, 200, 20)),
                              shadows: [
                                Shadow(
                                  color: Colors.white.withOpacity(0.3),
                                  offset: Offset(0, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom widget for password with visibility toggle
class PasswordCustomWidgetTextForm extends StatefulWidget {
  const PasswordCustomWidgetTextForm({
    super.key,
    required this.validator,
    required this.controller,
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    required this.keyboardType,
    required this.obscureText,
    required this.onVisibilityToggle,
  });

  final String? Function(String?)? validator;
  final TextEditingController controller;
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final bool obscureText;
  final VoidCallback onVisibilityToggle;

  @override
  State<PasswordCustomWidgetTextForm> createState() => _PasswordCustomWidgetTextFormState();
}

class _PasswordCustomWidgetTextFormState extends State<PasswordCustomWidgetTextForm> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: widget.keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator,
      controller: widget.controller,
      obscureText: _isObscure,
      obscuringCharacter: '•',
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 10),
        labelText: widget.label,
        hintText: widget.hintText,
        prefixIcon: Icon(widget.prefixIcon),
        suffixIcon: IconButton(
          icon: Icon(
            _isObscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.blue,
          ),
          onPressed: () {
            setState(() {
              _isObscure = !_isObscure;
            });
            widget.onVisibilityToggle();
          },
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}