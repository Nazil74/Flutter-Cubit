import 'package:backend_flutter/cubit/create_users/create_user_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _registerUser({
    required String nama,
    required String username,
    required String password,
  }) async {
    if (_namaController.text.trim().isEmpty ||
        _usernameController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Semua field wajib diisi!")));
      return;
    }

    context.read<CreateUserCubit>().createUser(
      nama: nama,
      username: username,
      password: password,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<CreateUserCubit, CreateUserState>(
        listener:(context, state) {
          state.maybeWhen(
            error: (errorMessage) {
              return showBottomSheet(
                context: context, 
                builder: (context) {
                  return SizedBox(
                    height: 300,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Registrasi Gagal: $errorMessage"),
                      ],
                    ),
                  );
                }
                );
            },
            success:(dataUser) {
              return showBottomSheet(
                enableDrag: true,
                showDragHandle: true,
                context: context, 
                builder: (context) {
                  return Container(
                    height: 300,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(height: 24),
                        Text("Registrasi Berhasil!"),
                      ],
                    ),
                  );
                },
                );
            },
            orElse: () {});
        },
        child: Stack(
          children: [
            SvgPicture.asset("assets/images/auth_bg.svg", fit: BoxFit.cover),
        
            Align(
              alignment: Alignment.center,
              child: Container(
                height: 400,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      "Register",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
        
                    SizedBox(height: 24),
        
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Nama :",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4),
                          TextField(controller: _namaController),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 16),
        
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Username :",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4),
                          TextField(controller: _usernameController),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 16),
        
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Password :",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4),
                          TextField(
                            controller: _passwordController,
                            obscureText: true,
                          ),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 16),
        
                    BlocBuilder<CreateUserCubit, CreateUserState>(
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );
        
                        return FilledButton(
                          onPressed: () => _registerUser(
                            nama: _namaController.text,
                            username: _usernameController.text,
                            password: _passwordController.text,
                          ),
                          
                          child: isLoading
                              ? CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.onPrimary,
                              )
                              : Text("Register"),
                        );
                      },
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
