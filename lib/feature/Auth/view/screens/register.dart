import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:start_end_project/core/wedgit/validator.dart';

import '../../cubit/auth_cubit.dart';
import '../../cubit/auth_state.dart';
import '../wedgit/custom_wedgit_gender.dart';
import '../wedgit/custom_wedgit_register.dart';
import 'login.dart';

class register extends StatelessWidget {
  register({super.key});

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController gender = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController id = TextEditingController();
  bool _obscureText = true;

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
                  child: BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is AuthRegisterSuccessState) {
                        if (state.data['status'] == 'success') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.data['message']),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                        }
                        if (state.data['status'] == 'error') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.data['message']),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    },
                    builder: (context, state) {
                      return Column(
                        children: [
                          // AuthCubit.get(context).fileimage != null()
                          SizedBox(height: 20),
                          Text(
                            'Join LapEliteHub',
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
                          CustomWidgetTextForm(
                            validator: (val) {
                              return MyValidators.displayNamevalidator(val);
                            },
                            controller: name,
                            label: 'name',
                            hintText: 'enter your name',
                            prefixIcon: Icons.person,
                            keyboardType: TextInputType.name,
                          ),
                          SizedBox(height: 20),
                          CustomWidgetTextForm(
                            validator: (val) {
                              return MyValidators.emailValidator(val);
                            },
                            controller: email,
                            label: 'email',
                            hintText: 'enter your email',
                            prefixIcon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                            child: PasswordCustomWidgetTextForm(
                              validator: (val) {
                                return MyValidators.passwordValidator(val);
                              },
                              controller: password,
                              label: 'password',
                              hintText: 'enter your password',
                              prefixIcon: Icons.lock,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: _obscureText,
                              onVisibilityToggle: () {
                                _obscureText = !_obscureText;
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          GenderSelection(genderController: gender),
                          SizedBox(height: 20),
                          CustomWidgetTextForm(
                            validator: (val) {
                              return MyValidators.phoneValidator(val);
                            },
                            controller: phone,
                            label: 'phone',
                            hintText: 'enter your phone',
                            prefixIcon: Icons.call,
                            keyboardType: TextInputType.phone,
                          ),
                          SizedBox(height: 20),
                          CustomWidgetTextForm(
                            validator: (val) {
                              return MyValidators.nationalIdValidator(val);
                            },
                            controller: id,
                            label: 'id',
                            hintText: 'enter your id',
                            prefixIcon: Icons.insert_drive_file_rounded,
                            keyboardType: TextInputType.number,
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
                                  if (state is AuthRegisterSuccessState) {
                                    if (state.data['status'] == 'success') {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.data['message']),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                                    }
                                    if (state.data['status'] == 'error') {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.data['message']),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  }
                                },
                                builder: (context, state) {
                                  return ElevatedButton(
                                    onPressed: () {
                                      AuthCubit.get(context).registerCubit(
                                        name: name.text.trim(),
                                        email: email.text.trim(),
                                        password: password.text.trim(),
                                        gender: gender.text.trim().toLowerCase(),
                                        phone: phone.text.trim(),
                                        nationalId: id.text.trim(),
                                      );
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
                                    child: Text(
                                      'Register',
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
                        ],
                      );
                    },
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
  final IconData prefixIcon;
  final String label;
  final String hintText;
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
        label: Text(widget.label),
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