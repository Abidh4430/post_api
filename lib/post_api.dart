import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostApi extends StatefulWidget {
  const PostApi({super.key});

  @override
  State<PostApi> createState() => _PostApiState();
}

class _PostApiState extends State<PostApi> {
  final _formkey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  bool isLoading = false;
  List<dynamic> users = [];

  Future<void> signup() async {
    if (!_formkey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    const String url = "http://51.20.70.184:80/api/signup";

    final body = {
      "email": emailController.text,
      "password": passwordController.text,
      "username": usernameController.text,
      "cpassword": confirmpasswordController.text,
      "phone": int.tryParse(phoneController.text) ?? 0,
      "profile": "hello"
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Signup Successful: ${data.toString()}")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error:${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Exception:$e")),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: "Email"),
                  validator: (value) => value!.isEmpty ? "Enter your email" : null,
                ),
                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(labelText: "username"),
                  validator: (value) => value!.isEmpty ? "Enter your username" : null,
                ),
                TextFormField(
                  controller: phoneController,
                  decoration: InputDecoration(labelText: "Phone No"),
                  validator: (value) => value!.isEmpty ? "Enter your phone number" : null,
                ),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(labelText: "Password"),
                  validator: (value) => value!.isEmpty ? "Enter your password" : null,
                ),
                TextFormField(
                  controller: confirmpasswordController,
                  decoration: InputDecoration(labelText: "Confirm Password"),
                  validator: (value) => value!.isEmpty ? "Confirm your password" : null,
                ),
                SizedBox(height: 20),
                Center(
                  child: isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: () {
                            signup();
                          },
                          child: Text("Sign up"),
                        ),
                ),
                SizedBox(height: 15),
                Text("Users List"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}