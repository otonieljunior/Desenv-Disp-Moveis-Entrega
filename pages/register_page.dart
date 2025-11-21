import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F0F6),
      appBar: AppBar(title: Text('Cadastro')),
      body: Center(
        child: Container(
          width: 360,
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF9C27B0), Color(0xFF6A1B9A)]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _emailCtl, decoration: InputDecoration(fillColor: Colors.white, filled: true, hintText: 'email')),
              SizedBox(height: 12),
              TextField(controller: _passCtl, decoration: InputDecoration(fillColor: Colors.white, filled: true, hintText: 'Senha'), obscureText: true),
              SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black87),
                onPressed: () {
                  
                  Navigator.pop(context);
                },
                child: Text('Cadastrar'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
