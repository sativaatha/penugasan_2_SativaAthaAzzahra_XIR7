import 'package:flutter/material.dart';
import 'package:flutter_application_5/services/user.dart';
import 'package:flutter_application_5/widgets/alert.dart';

class RegisterUserView extends StatefulWidget {
  const RegisterUserView({super.key});

  @override
  State<RegisterUserView> createState() => _RegisterUserViewState();
}

class _RegisterUserViewState extends State<RegisterUserView> {
  UserService user = UserService();
  final formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  List roleChoice = ["admin", "kasir"];
  String? role;
  
  // State untuk Loading Spinner
  bool isLoading = false;
  
  // State untuk Show/Hide Password
  bool obscurePassword = true; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Register User"),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Register Akun Baru",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// INPUT NAMA
                    TextFormField(
                      controller: name,
                      decoration: _inputDecoration(
                        label: "Name",
                        icon: Icons.person,
                      ),
                      validator: (value) =>
                          value!.isEmpty ? 'Nama harus diisi' : null,
                    ),
                    const SizedBox(height: 15),

                    /// INPUT EMAIL
                    TextFormField(
                      controller: email,
                      decoration: _inputDecoration(
                        label: "Email",
                        icon: Icons.email,
                      ),
                      validator: (value) =>
                          value!.isEmpty ? 'Email harus diisi' : null,
                    ),
                    const SizedBox(height: 15),

                    /// INPUT ROLE
                    DropdownButtonFormField(
                      value: role,
                      decoration: _inputDecoration(
                        label: "Role",
                        icon: Icons.people,
                      ),
                      items: roleChoice.map((r) {
                        return DropdownMenuItem(
                          value: r,
                          child: Text(r),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          role = value.toString();
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Role harus dipilih' : null,
                    ),
                    const SizedBox(height: 15),

                    /// INPUT PASSWORD (WITH SHOW/HIDE)
                    TextFormField(
                      controller: password,
                      obscureText: obscurePassword,
                      decoration: _inputDecoration(
                        label: "Password",
                        icon: Icons.lock,
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscurePassword ? Icons.visibility_off : Icons.visibility,
                            color: Colors.pink,
                          ),
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? 'Password harus diisi' : null,
                    ),
                    const SizedBox(height: 25),

                    /// BUTTON REGISTER DENGAN LOADING SPINNER
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        disabledBackgroundColor: Colors.pink.shade200,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: isLoading 
                        ? null 
                        : () async {
                            if (formKey.currentState!.validate()) {
                              setState(() {
                                isLoading = true;
                              });

                              var data = {
                                "name": name.text,
                                "email": email.text,
                                "role": role,
                                "password": password.text,
                              };

                              var result = await user.registerUser(data);

                              if (mounted) {
                                setState(() {
                                  isLoading = false;
                                });
                              }

                              if (result.status == true) {
                                // Tampilkan Alert Berhasil
                                AlertMessage().showAlert(context, "Register Berhasil! Silahkan Login", true);

                                // Navigasi ke LOGIN (Bukan langsung Dashboard)
                                Future.delayed(const Duration(milliseconds: 1500), () {
                                  if (mounted) {
                                    Navigator.pushNamedAndRemoveUntil(
                                      context, 
                                      '/login', 
                                      (route) => false,
                                    );
                                  }
                                });
                              } else {
                                AlertMessage().showAlert(context, result.message, false);
                              }
                            }
                          },
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : const Text(
                              "Register",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// HELPER INPUT DECORATION
  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.pink),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.pink, width: 2),
      ),
    );
  }
}