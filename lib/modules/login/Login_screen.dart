import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newpro9/modules/resset_password/ResetPasswordPage.dart';
import 'package:newpro9/shared/components/components.dart';

class Login_screen extends StatefulWidget {
  @override
  State<Login_screen> createState() => _Login_screenState();
}

class _Login_screenState extends State<Login_screen> {
  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          'TOPRATED',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.red,
            letterSpacing: 2,
            shadows: [
              Shadow(
                blurRadius: 4.0,
                color: Colors.black26,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        // centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LOGIN',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                onFieldSubmitted: (String value) {
                  print(value);
                },
                onChanged: (String value) {
                  print(value);
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'email address must not be empty';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              defaultFormField(
                readOnly: false,
                controller: passwordController,
                type: TextInputType.visiblePassword,
                onSubmit: (value) {},
                onChange: (value) {},
                validate: (value) {
                  if (value!.isEmpty) return 'Password must not be empty';
                  return null;
                },
                label: 'Password',
                prefix: Icons.lock,
                suffix: isPassword ? Icons.visibility_off : Icons.visibility,
                isPassword: isPassword,
                suffixPressed: () {
                  setState(() {
                    isPassword = !isPassword; // تقلب قيمة الباسورد
                  });
                },
              ),

              SizedBox(height: 20),
              Container(
                height: 40,
                color: Colors.red,
                width: double.infinity,
                child: MaterialButton(
                  onPressed: () {
                    print(emailController.text);
                    print(passwordController.text);
                  },
                  child: Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              defaultButton(
                width: double.infinity,
                background: Colors.blue,
                function: () {
                  if (formKey.currentState!.validate())
                    print(emailController.text);
                  print(passwordController.text);
                },
                text: 'login',
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResetPasswordPage(),
                        ),
                      );
                    },
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'don\'t have an account?',
                    style: TextStyle(color: Colors.white),
                  ),
                  TextButton(onPressed: () {}, child: Text('Sign up now')),
                ],
              ),
              Row(
                children: [
                  Theme(
                    data: Theme.of(context).copyWith(
                      unselectedWidgetColor: Colors.white, //
                    ),
                    child: Checkbox(
                      value: false, //
                      onChanged: (bool? value) {
                        //  state ValueNotifi
                      },
                      activeColor: Colors.white,
                      checkColor: Colors.black, //
                    ),
                  ),
                  Text("Remember me", style: TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.black,
    );
  }
}
