import 'package:flutter/material.dart';
import 'package:flutter_application_5/services/user.dart';
import 'package:flutter_application_5/widgets/alert.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  UserService user = UserService();
  final formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isLoading = false; // State untuk kontrol loading
  bool showPass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Dekoratif
            Container(
              height: 120,
              decoration: const BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: const Center(
                child: Icon(Icons.person_pin, size: 70, color: Colors.white),
              ),
            ),
            
            // Box Form Login
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 5,
                  )
                ],
              ),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const Text(
                      "Silahkan Masuk",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Input Email
                    TextFormField(
                      controller: email,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(Icons.email, color: Colors.pink),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (value) => value!.isEmpty ? 'Email harus diisi' : null,
                    ),
                    const SizedBox(height: 15),
                    
                    // Input Password
                    TextFormField(
                      controller: password,
                      obscureText: showPass,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: const Icon(Icons.lock, color: Colors.pink),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => showPass = !showPass),
                          icon: Icon(showPass ? Icons.visibility : Icons.visibility_off),
                          color: Colors.pink,
                        ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (value) => value!.isEmpty ? 'Password harus diisi' : null,
                    ),
                    const SizedBox(height: 25),
                    
                    // Tombol LOGIN dengan Loading Spinner
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: MaterialButton(
                        onPressed: isLoading ? null : () async { // Disable jika sedang loading
                          if (formKey.currentState!.validate()) {
                            setState(() => isLoading = true); // Aktifkan loading
                            
                            var data = {"email": email.text, "password": password.text};
                            var result = await user.loginUser(data);
                            
                            if (mounted) setState(() => isLoading = false); // Matikan loading
                            
                            if (result.status == true) {
                              AlertMessage().showAlert(context, result.message, true);
                              Future.delayed(const Duration(seconds: 2), () {
                                if (mounted) Navigator.pushReplacementNamed(context, '/dashboard');
                              });
                            } else {
                              AlertMessage().showAlert(context, result.message, false);
                            }
                          }
                        },
                        color: Colors.pink,
                        disabledColor: Colors.pink.shade200, // Warna saat loading (disable)
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: isLoading 
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : const Text(
                              "LOGIN", 
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                            ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Tombol Ke Register
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Belum punya akun? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text(
                            "Register",
                            style: TextStyle(
                              color: Colors.pink,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}