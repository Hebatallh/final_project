<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
=======
// import 'package:finalproject/features/auth/presentation/pages/login_page/auth_header_login.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart'; // تأكدي من استيراد Provider
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';
// import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_results.dart'; // تأكدي من استيراد هذا الملف
// import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
// import 'package:finalproject/features/auth/presentation/widgets/base/base_logo.dart';
// import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
// import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';
// import 'package:finalproject/shared/widgets/buttons/app_button.dart';
// import 'package:finalproject/shared/widgets/cards/glass_card.dart';
>>>>>>> 60a7718fa0038509f62c28d28b2dd76b13afb4f6

// class RegisterPage extends StatelessWidget {
//   const RegisterPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider<RegisterController>(
//       create: (_) => RegisterController(),
//       child: const _RegisterScreenContent(),
//     );
//   }
// }

// class _RegisterScreenContent extends StatefulWidget {
//   const _RegisterScreenContent();

//   @override
//   State<_RegisterScreenContent> createState() => _RegisterScreenContentState();
// }

// class _RegisterScreenContentState extends State<_RegisterScreenContent> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }

//   void _listenToAuthState(BuildContext context, RegisterController controller) {
//     final state = controller.state;

//     switch (state) {
//       case AuthMessage(message: final msg):
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(msg), backgroundColor: Colors.green),
//           );
//           controller.resetState();
//           Navigator.pop(context);
//         });
//         break;

//       case AuthFailure(message: final msg):
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(msg), backgroundColor: Colors.red),
//           );
//           controller.resetState();
//         });
//         break;
//       default:
//         break;
//     }
//   }

//   Future<void> _register(RegisterController controller) async {
//     FocusScope.of(context).unfocus();
//     if (!(_formKey.currentState?.validate() ?? false)) return;

//     await controller.register(
//       name: _nameController.text,
//       email: _emailController.text,
//       password: _passwordController.text,
//       confirmPassword: _confirmPasswordController.text,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<RegisterController>(
//       builder: (context, controller, child) {
//         _listenToAuthState(context, controller);
        
//         return _RegisterView(
//           controller: controller,
//           formKey: _formKey,
//           nameController: _nameController,
//           emailController: _emailController,
//           passwordController: _passwordController,
//           confirmPasswordController: _confirmPasswordController,
//           onRegister: () => _register(controller),
//           onLogin: () => Navigator.pop(context),
//         );
//       },
//     );
//   }
// }

// class _RegisterView extends AuthPage {
//   final RegisterController controller;
//   final GlobalKey<FormState> formKey;
//   final TextEditingController nameController;
//  final TextEditingController emailController;
//   final TextEditingController passwordController;
//   final TextEditingController confirmPasswordController;
//   final VoidCallback onRegister;
//   final VoidCallback onLogin;

//   const _RegisterView({
//     required this.controller,
//     required this.formKey,
//     required this.nameController,
//     required this.emailController,
//     required this.passwordController,
//     required this.confirmPasswordController,
//     required this.onRegister,
//     required this.onLogin,
//   });

//   @override
//   Widget buildAuthBody(BuildContext context) {
//     return Column(
//       children: [
//         AppSpacing.instance.verticalLG,
//         GlassCard(
//           child: Column(
//             children: [
//               RegisterForm(
//                 formKey: formKey,
//                 controller: controller,
//                 nameController: nameController,
//                 emailController: emailController,
//                 passwordController: passwordController,
//                 confirmPasswordController: confirmPasswordController,
//               ),
//               AppSpacing.instance.verticalLG,
//               AppButton(
//                 text: 'Sign Up',
//                 icon: Icons.person_add_alt_1,
//                 isLoading: controller.isLoading,
//                 isDisabled: controller.isLoading,
//                 onTap: onRegister,
//               ),
//             ],
//           ),
//         ),
//         AppSpacing.instance.verticalLG,
//         AuthFooter(
//           text: 'Already have an account?',
//           actionText: 'Login',
//           onTap: onLogin,
//         ),
//       ],
//     );
//   }
// }