import 'dart:io';

import 'package:eckart_clone/admin/admin_page.dart';
import 'package:eckart_clone/api_service/loginApi.dart';
import 'package:eckart_clone/screens/bottom.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../gradient_designs/logingradient.dart';
import 'homepage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {


  Future saveToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
  }

  bool _isPasswordHidden = true;
  final _formKey = GlobalKey<FormState>();
  // File? selectImage;
  // final ImagePicker _picker = ImagePicker();
  // Future<void>pickImage(ImageSource source) async {
  //   final XFile? Image = await _picker.pickImage(
  //       source: ImageSource.gallery);
  //   final XFile? image = await _picker.pickImage(source: ImageSource.camera);
  //   if (image != null) {
  //     setState(() {
  //       selectImage = File(image.path);
  //     });
  //   }
  // }
  // void openImagePicker() {
  //   showModalBottomSheet(
  //     context: context,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (context) {
  //       return Wrap(
  //         children: [
  //
  //           ListTile(
  //             leading: Icon(Icons.camera_alt),
  //             title: Text("Camera"),
  //             onTap: () => pickImage(ImageSource.camera),
  //           ),
  //
  //           ListTile(
  //             leading: Icon(Icons.photo),
  //             title: Text("Gallery"),
  //             onTap: () => pickImage(ImageSource.gallery),
  //           ),
  //
  //         ],
  //       );
  //     },
  //   );
  // }

  TextEditingController number = TextEditingController();
  TextEditingController password = TextEditingController();

  Loginapi loginapi = Loginapi();
  // void login() async {
  //   final success = await loginapi.loginUser(number.text, password.text);
  //   if ("success" == true) {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => MainNavigation(),
  //       ),
  //     );
  //   }else{
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Login Failed")),
  //     );
  //   }
  //
  // }
  void login() async {

    final success = await loginapi.loginUser(
      number.text,
      password.text,
    );

    if (success) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AdminPage(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Failed")),
      );

    }
  }
  @override
  Widget build(BuildContext context) {
    return LoginGradient(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          titleSpacing: 15,
          title: Text(
            "Login Page",
            style: TextStyle(
              color: Color(0xff7434a1),
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.transparent,
        ),
        body: Form(
          key: _formKey,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 100,
                        backgroundColor: Colors.transparent,
                        // backgroundImage: selectImage != null
                        //     ? FileImage(selectImage!)
                        //     : null,
                        // child: selectImage == null
                      child: IconButton(
                          onPressed:(){},
                          icon: Icon(Icons.person, size: 100),
                          color: Colors.black,
                        )
                      ),
                      SizedBox(height: 15),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Mobile Number",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5),
                      TextFormField(
                        controller: number,
                        maxLength: 10,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          visualDensity: VisualDensity(horizontal: 0,vertical: -2),
                          hintText: "Enter your number",
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black,style: BorderStyle.solid),
                            borderRadius: BorderRadius.circular(10),
                          ),

                        ),

                        validator: ((value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your number";
                          }
                          if (value.length < 10) {
                            return "Please enter a valid number";
                          }
                          return null;
                        }),
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 1),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Password",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5),
                      TextFormField(
                        controller: password,
                        obscureText: _isPasswordHidden,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          hintText: "Enter your password",
                          suffixIcon: IconButton(onPressed: (){setState(() {

                            _isPasswordHidden = !_isPasswordHidden;
                          });
                          }, icon: Icon(_isPasswordHidden?Icons.visibility:Icons.visibility_off)),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        validator: ((value) {
                          if (value!.isEmpty) {
                            return "Please enter your password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        }),
                      ),
                      SizedBox(height: 5),
                      Row(

                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                              onPressed: () {},
                              child: Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,

                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              // onPressed: () async {
                              //   if (_formKey.currentState!.validate()) {
                              //     // await AuthServices.loginUser();
                              //     // Navigator.pushReplacement(
                              //     //   context,
                              //     //   MaterialPageRoute(
                              //     //     builder: (context) =>
                              //     //         AppGradient(child: HomePage()),
                              //     //   ),
                              //     // );
                              //   }
                              // },
                              onPressed:login ,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: BorderSide(color: Colors.black),
                                ),
                              ),
                              child: Text("Login"),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 10),
                      // Row(
                      //   crossAxisAlignment: CrossAxisAlignment.center,
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     Text("New to Elite Wear?"),
                      //     TextButton(onPressed: (){}, child: Text("Create Account",style: TextStyle(color: Colors.black),))
                      //   ],
                      // )

                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ),
    );
  }
}
