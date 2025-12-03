import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Variabel untuk menyembunyikan / menampilkan password
  bool _isObscure = true;

  // Key untuk form
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login LogiTrack"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // form validator
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================
              // TEXTFORMFIELD PASSWORD
              // ============================
              TextFormField(
                obscureText: _isObscure, // sesuai instruksi: teks disembunyikan
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),

                  // Icon untuk menampilkan / menyembunyikan password
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      // Saat tombol ditekan, ubah status tampil/sembunyi
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                ),

                // VALIDATOR SESUAI INSTRUKSI
                validator: (value) {
                  // 1. Tidak boleh kosong
                  if (value == null || value.isEmpty) {
                    return "Password tidak boleh kosong";
                  }

                  // 2. Minimal 6 karakter
                  if (value.length < 6) {
                    return "Password minimal 6 karakter";
                  }

                  return null; // valid
                },
              ),

              const SizedBox(height: 20),

              // Tombol Login (untuk uji validasi)
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login valid")),
                    );
                  }
                },
                child: const Text("Login"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
