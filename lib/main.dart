import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {

  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState()
      => _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  bool isLogin = true;

  Widget textField(

      String hint,
      IconData icon,

      {bool password = false}) {

    return Container(

      margin:
          const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(15),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black12,

            blurRadius: 8,
          )
        ],
      ),

      child: TextField(

        obscureText: password,

        decoration: InputDecoration(

          prefixIcon: Icon(icon),

          hintText: hint,

          border:
              InputBorder.none,

          contentPadding:
              const EdgeInsets.all(18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xffF4F6FA),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding:
                const EdgeInsets.all(25),

            child: Column(

              children: [

                const SizedBox(height: 20),

                /// ⭐ Profile
                Container(

                  height: 110,
                  width: 110,

                  decoration: BoxDecoration(

                    shape:
                        BoxShape.circle,

                    gradient:
                        const LinearGradient(

                      colors: [

                        Colors.purple,
                        Colors.blue,
                      ],
                    ),

                    boxShadow: [

                      BoxShadow(

                        color:
                            Colors.blue
                                .withOpacity(.4),

                        blurRadius: 20,
                      )
                    ],
                  ),

                  child: const Icon(

                    Icons.person,

                    color:
                        Colors.white,

                    size: 70,
                  ),
                ),

                const SizedBox(height: 25),

                /// ⭐ LOGIN REGISTER BUTTON
                Container(

                  decoration: BoxDecoration(

                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius
                            .circular(
                                30),
                  ),

                  child: Row(

                    children: [

                      tabButton(
                          "Login",
                          true),

                      tabButton(
                          "Register",
                          false),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// ⭐ FORM
                if (!isLogin)
                  textField(
                      "Full Name",
                      Icons.person),

                textField(
                    "Email",
                    Icons.email),

                textField(
                  "Password",
                  Icons.lock,
                  password: true,
                ),

                const SizedBox(height: 10),

                /// ⭐ Gradient Button
                GestureDetector(

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(

                      SnackBar(

                        content: Text(

                          isLogin
                              ? "Login Success 🎉"
                              : "Register Success 🎉",
                        ),
                      ),
                    );
                  },

                  child: Container(

                    width: double.infinity,

                    padding:
                        const EdgeInsets
                            .all(18),

                    decoration:
                        BoxDecoration(

                      borderRadius:
                          BorderRadius
                              .circular(
                                  15),

                      gradient:
                          const LinearGradient(

                        colors: [

                          Colors
                              .purple,

                          Colors.blue,
                        ],
                      ),

                      boxShadow: [

                        BoxShadow(

                          color: Colors
                              .blue
                              .withOpacity(
                                  .4),

                          blurRadius:
                              12,
                        )
                      ],
                    ),

                    child: Center(

                      child: Text(

                        isLogin
                            ? "LOGIN"
                            : "REGISTER",

                        style:
                            const TextStyle(

                          color:
                              Colors
                                  .white,

                          fontWeight:
                              FontWeight
                                  .bold,

                          fontSize:
                              18,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// ⭐ Switch Mode
                TextButton(

                  onPressed: () {

                    setState(() {

                      isLogin =
                          !isLogin;
                    });
                  },

                  child: Text(

                    isLogin

                        ? "Don't have account? Register"

                        : "Already have account? Login",
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ⭐ Tab Button
  Widget tabButton(

      String text,
      bool loginTab) {

    bool active =
        isLogin == loginTab;

    return Expanded(

      child: GestureDetector(

        onTap: () {

          setState(() {

            isLogin =
                loginTab;
          });
        },

        child: Container(

          padding:
              const EdgeInsets
                  .all(14),

          decoration:
              BoxDecoration(

            gradient: active

                ? const LinearGradient(

                    colors: [

                      Colors
                          .purple,

                      Colors.blue,
                    ],
                  )

                : null,

            borderRadius:
                BorderRadius
                    .circular(
                        30),
          ),

          child: Center(

            child: Text(

              text,

              style: TextStyle(

                color: active

                    ? Colors.white

                    : Colors.black,

                fontWeight:
                    FontWeight
                        .bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}