import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _signup() async {
    if (_formKey.currentState!.validate()) {
      final success = await context.read<AuthProvider>().signup(
        _emailController.text.trim(),
        _passwordController.text,
        _nameController.text.trim(),
      );
      if (success && mounted) {
        context.go('/dashboard');
      } else if (mounted) {
        final error = context.read<AuthProvider>().errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error ?? 'Signup Failed')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(title: const Text('Sign Up'), backgroundColor: Colors.transparent, elevation: 0, foregroundColor: Theme.of(context).colorScheme.primary,),
       body: SafeArea(
         child: Center(
           child: SingleChildScrollView(
             padding: const EdgeInsets.all(24.0),
             child: Form(
               key: _formKey,
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.stretch,
                 children: [
                   Text(
                     'Create Account',
                     textAlign: TextAlign.center,
                     style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                   ),
                   const SizedBox(height: 32),
                   TextFormField(
                     controller: _nameController,
                     decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person)),
                     validator: (value) => value == null || value.isEmpty ? 'Enter your name' : null,
                   ),
                   const SizedBox(height: 16),
                   TextFormField(
                     controller: _emailController,
                     decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
                     keyboardType: TextInputType.emailAddress,
                     validator: Validators.validateEmail,
                   ),
                   const SizedBox(height: 16),
                   TextFormField(
                     controller: _passwordController,
                     decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
                     obscureText: true,
                     validator: Validators.validatePassword,
                   ),
                   const SizedBox(height: 24),
                   Consumer<AuthProvider>(
                     builder: (context, auth, child) {
                       if (auth.isLoading) {
                         return const Center(child: CircularProgressIndicator());
                       }
                       return ElevatedButton(
                         onPressed: _signup,
                         child: const Text('Sign Up'),
                       );
                     },
                   ),
                 ],
               ),
             ),
           ),
         ),
       ),
     );
  }
}
