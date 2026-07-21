import 'package:flutter/material.dart';
import 'package:ncmt_college/constants/colors.dart';
import 'package:ncmt_college/screens/registration_screen.dart';
import 'package:ncmt_college/widgets/custom_texformfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 100,
            left: 16,
            right: 16,
            bottom: 100,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/todo_icon.jpg',
                    width: 120,
                    height: 120,
                  ),

                  SizedBox(height: 40),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          // keyboardType: TextInputType.,
                          // validator: ,
                          // onChanged: (value) => ,
                          controller: emailController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            hintText: 'Email',
                            labelText: 'Email',
                          ),
                        ),

                        // CustomTextFormField(controller: controller, labelText: labelText, hintText: hintText)

                        CustomTextFormField(
                          controller: emailController,
                          labelText: 'email',
                          hintText: 'email',
                          isPassword: false,
                        ),
                        // CustomTextFormField(
                        //   controller: emailController,
                        //   labelText: 'Email',
                        //   hintText: 'Enter your email',
                        // ),
                        SizedBox(height: 12),

                        // TextFormField(
                        //   // keyboardType: TextInputType.name,
                        //   controller: passwordController,
                        //   validator: (value) {

                        //   },
                        //   obscureText: true,
                        //   decoration: InputDecoration(
                        //     border: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(16),
                        //     ),
                        //     hintText: 'Password',
                        //     labelText: 'Password',
                        //   ),
                        // ),
                        CustomTextFormField(
                          controller: passwordController,
                          labelText: 'Password',
                          hintText: 'Password',
                          isPassword: true,
                        ),

                        // CustomTextFormField(labelText: 'Email', hintText: 'Email', textController: emailController),
                        // SizedBox(height: 24,),
                        // CustomTextFormField(labelText: 'Password', hintText: 'password', textController: passwordController),
                        SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {},
                            child: Text('Login'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: whiteColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(16),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Dont have an account?'),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return RegistrationScreen(email: emailController.text,);
                                    },
                                  ),
                                );
                              },
                              child: Text('Register'),
                            ),
                          ],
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
}
