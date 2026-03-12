import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/screen/moviel_list_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController _userC = TextEditingController();
  final TextEditingController _passC = TextEditingController();
  bool isLogin = false;

  void _login() {
    String user = _userC.text;
    String pass = _passC.text;

    if(user == "123230033" && pass == "033") {
      setState(() {
        isLogin = true;
      });
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => MovieListPage(username: user))
      );
    } else {
      setState(() {
        isLogin = false;
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isLogin ? 'Login Berhasil' : 'Login Gagal'),
      backgroundColor: isLogin ? Colors.green : Colors.red,
      ),
      
    );

  } 
  @override
  Widget build(BuildContext context) {
    /*
      buatlah tampilan login sederhana dengan menggunakan widget TextField untuk input username dan password, serta ElevatedButton untuk tombol login.
      - TextField untuk username dengan hint text "Username"
      - TextField untuk password dengan hint text "Password" dan obscureText true
      - ElevatedButton dengan text "Login" yang ketika ditekan akan menampilkan snackbar dengan pesan
        "Login berhasil" jika username dan password tidak kosong, atau "Login gagal" jika salah satu atau kedua field kosong.
      - jika login berhasil, navigasikan ke halaman MovieListPage (buat halaman MovieListPage 
    
     */
    
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Login",
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Welcome back to MiniLens!",
              style: TextStyle(fontSize: 16, color: Colors.black45),
            ),
            SizedBox(height: 16),
            _usernameField(),
            SizedBox(height: 16),
            _passwordField(),
            SizedBox(height: 24),
            _loginButton(),
          ],
        ),
      ),
    );
  }

  Widget _usernameField() {
    return TextField(
      controller: _userC,
      decoration: InputDecoration(
        hintText: "Username",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _passwordField() {
    return TextField(
      controller: _passC,
      decoration: InputDecoration(
        hintText: "Username",
        border: OutlineInputBorder(),
      ),
      obscureText: true,
    );
  }

  Widget _loginButton() {
    return ElevatedButton(
      onPressed: _login,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 48),
        backgroundColor: Colors.white38,
        foregroundColor: Colors.black,
        shape: LinearBorder(),
      ),
      child: Text("Login", style: TextStyle(fontSize: 16)),
    );
  }
}
