import 'package:flutter/material.dart';
import 'package:pulse_community/core/services/auth_services.dart';
import 'package:pulse_community/model/model_page.dart';
import 'package:pulse_community/shared/contants.dart';
import 'package:pulse_community/view/auth/register_screen.dart';
import 'package:pulse_community/view/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtr = TextEditingController();

  final passwordCtr = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isSelected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: Image.asset('assets/images/pulse_icon.png'),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Pulse',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Welcome back',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'EMAIL ADDRESS',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    TextFormField(
                      controller: emailCtr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your email';
                        } else if (!value.contains('@')) {
                          return 'Enter valid email';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: 'name@gmail.com',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        filled: true,
                        fillColor: Colors.blue[50],
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'PASSWORD',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    TextFormField(
                      controller: passwordCtr,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your password';
                        } else if (value.length < 6) {
                          return 'Invalid password';
                        }
                        return null;
                      },
                      obscureText: isSelected,
                      decoration: InputDecoration(
                        hintText: '...........',
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontWeight: FontWeight.bold,
                        ),
                        filled: true,
                        fillColor: Colors.blue[50],
                        border: OutlineInputBorder(borderSide: BorderSide.none),

                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isSelected = !isSelected;
                            });
                          },
                          icon: Icon(
                            isSelected
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 28),
                    MaterialButton(
                      height: 60,
                      minWidth: double.infinity,
                      color: Colors.blue,
                      textColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });
                        final model = AuthModel(
                          email: emailCtr.text.trim(),
                          password: passwordCtr.text.trim(),
                        );
                        if (formKey.currentState!.validate()) {
                          final userCred = await AuthServices().loginUser(
                            model,
                          );
                          if (userCred != null && userCred.user != null) {
                            if (context.mounted) {
                              customScackbbar(
                                context,
                                text: 'Logged in successfully.',
                              );
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                                (route) => false,
                              );
                            }
                          } else {
                            if (context.mounted) {
                              setState(() {
                                isLoading = false;
                              });
                              customScackbbar(
                                context,
                                text: 'No account found with this email.',
                                color: Colors.red,
                              );
                            }
                          }
                        }
                      },
                      child: isLoading
                          ? CircularProgressIndicator()
                          : Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don\t have account? ',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        InkWell(
                          onTap: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Sign Up',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
