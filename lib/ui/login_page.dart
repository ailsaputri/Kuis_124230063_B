import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String username = "";
  String password = "";
  bool isLoginSuccess = true;
  bool _isHidden = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Hello",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ), const SizedBox(height: 5,),
            const Text(
              "Welcome to the App",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            _usernameField(),
            _passwordField(),
            _loginButton(),
          ],
        )
      ),
    );
  }

  Widget _usernameField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField( //kayak teks input tapi typenya teks
        enabled: true,
        onChanged:(value) { //fungsinya ketika setiap ada nilai yang berubah bakalan di tampung di username
          username = value;
        },
        decoration: InputDecoration(
          hintText: 'Username', //macam placeholder
          contentPadding: const EdgeInsets.all(8.0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
            borderSide: BorderSide(color: Colors.lightBlue)
          )
        ),
      ),
    );
  }

  Widget _passwordField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField( //kayak teks input tapi typenya teks
        obscureText: _isHidden ,
        onChanged:(value) { //fungsinya ketika setiap ada nilai yang berubah bakalan di tampung di username
          password = value;
        },
        decoration: InputDecoration(
          hintText: 'Password', 
          suffixIcon: GestureDetector(
                onTap: _togglePasswordView,
                child: Icon(
                  _isHidden ? Icons.visibility : Icons.visibility_off, // Add this line
                ),
              ),
          contentPadding: const EdgeInsets.all(8.0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
            borderSide: BorderSide(color: Colors.lightBlue)
          )
        ),
      ),
    );
  }

  Widget _loginButton(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.lightBlue,
          padding: EdgeInsets.symmetric(vertical: 15)
        ),
        onPressed: () {
          String text = '';
          if (username == "ailsa"  && password == "063"){
            setState(() {
              text = "Login Sukses!";
              isLoginSuccess = true;
            });
            Navigator.pushReplacement(context, 
            MaterialPageRoute(builder: (context){
              return HomePage (username: username);
            }
            )
            );
          } else {
            setState(() {
              text = "Login Gagal!";
              isLoginSuccess = false;
            });
          }
          SnackBar snackBar = SnackBar(content: Text(text));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }, 

        child: Text("Login", style: TextStyle(color: Colors.white),),
      ),
    );
  }
  
  void _togglePasswordView() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }
}