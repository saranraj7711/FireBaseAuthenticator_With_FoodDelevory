import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'colors.dart';
import 'constands.dart';
import 'home.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var _email, _password;

  void loging(BuildContext context) async {
    await Firebase.initializeApp();
    return await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: _email, password: _password)
        .catchError((onError) {
      print(onError);
    }).then((authUser) {
      if (authUser.user != null) {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return HomeScreen();
        }));
      }
    });
  }

  GlobalKey<FormState> validate = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: Form(
            key: validate,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.asset(
                      bg_img,
                      height: height * 0.40,
                      width: width,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: height * 0.45,
                      width: width,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            stops: [0.3, 0.7],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.white]),
                      ),
                      // color: Colors.orange,
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 40,
                      child: Center(
                        child: Text(
                          appName,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 25),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 18,
                      right: 0,
                      left: 0,
                      child: Center(
                        child: Text(
                          slogan,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: Container(
                    child: Text(
                      '  $login',
                      style:
                          TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                    ),
                    decoration: BoxDecoration(
                        border:
                            Border(left: BorderSide(color: primary, width: 5)),
                        gradient: LinearGradient(colors: [
                          primary.withOpacity(0.3),
                          primary.withOpacity(0.1)
                        ])),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    onSaved: (emailsave) {
                      _email = emailsave;
                    },
                    validator: (email) {
                      if (email!.isEmpty) {
                        return 'Please Enter your mail';
                      } else if (!RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                          .hasMatch(email)) return 'Please Enter valid mail';
                      {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: primary)),
                        prefixIcon: Icon(
                          Icons.mail,
                          color: primary,
                        ),
                        labelText: 'Email Address',
                        labelStyle: TextStyle(fontSize: 16, color: primary)),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: TextFormField(
                    onSaved: (passwordsave) {
                      _password = passwordsave;
                    },
                    validator: (password) {
                      if (password!.isEmpty)
                        return 'Please Enter your password';
                      else if (password.length < 6)
                        return 'Please Enter 6 digite above ';
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: primary)),
                        prefixIcon: Icon(
                          Icons.lock,
                          color: primary,
                        ),
                        labelText: 'Password',
                        labelStyle: TextStyle(fontSize: 16, color: primary)),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        forget,
                        style: TextStyle(fontSize: 15, color: primary),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: SizedBox(
                    width: width,
                    height: height * 0.06,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0))),
                      onPressed: () {
                        if (validate.currentState!.validate()) {
                          validate.currentState!.save();
                          loging(context);
                          // if (_email == 'saran@gmail.com' &&
                          //     _password == 'neymarsaran') {
                          //   Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //         builder: (context) => HomeScreen()),
                          //   );
                          //   FocusScope.of(context).unfocus();
                          // } else {
                          //   print('not valid');
                          // }
                        }
                      },
                      child: Text(
                        loginAccount,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(dontaccount),
                      TextButton(
                          onPressed: () {},
                          child: Text(
                            creataccount,
                            style: TextStyle(fontSize: 15, color: primary),
                          ))
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
