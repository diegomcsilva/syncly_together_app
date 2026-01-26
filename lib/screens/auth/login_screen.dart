// lib/screens/auth/login_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isFormValid = false;
  bool _loading = false;
  bool _obscureText = true;
  IconData _iconEye = Icons.remove_red_eye_outlined;

  @override
  void initState() {
    super.initState();
    _emailCtrl.addListener(_updateForm);
    _passCtrl.addListener(_updateForm);
    _obscureText = true;
    _iconEye = Icons.remove_red_eye_outlined;
  }

  void _updateForm() {
    setState(() {
      _isFormValid = _emailCtrl.text.isNotEmpty && _passCtrl.text.isNotEmpty;
    });
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
      _iconEye = _obscureText ? Icons.remove_red_eye_outlined : Icons.visibility_off_outlined;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // A cor de fundo geral da tela é um cinza claro
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Ícone de Checkbox
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 20.0, bottom: 10.0),
                  child: Icon(
                    Icons.check_circle_outline, // Ou um ícone personalizado
                    color: Colors.blue, // Cor aproximada
                    size: 80.0,
                  ),
                ),
              ),

              // 2. Título e Subtítulo
              const Center(
                child: Text(
                  'Sua família conectada',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 30.0),
                  child: Text(
                    'Memórias e organização em um só lugar',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

              // 3. Botões Entrar/Cadastrar (Segmented Button, mas simulado com Row)
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 40.0),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       Expanded(
              //         child: ElevatedButton(
              //           onPressed: () {},
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor: Colors.white,
              //             foregroundColor: Colors.black,
              //             elevation: 0,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //               side: const BorderSide(color: Colors.grey, width: 0.5),
              //             ),
              //             padding: const EdgeInsets.symmetric(vertical: 12),
              //           ),
              //           child: const Text('Entrar', style: TextStyle(fontWeight: FontWeight.bold)),
              //         ),
              //       ),
              //       const SizedBox(width: 8),
              //       Expanded(
              //         child: OutlinedButton(
              //           onPressed: () {},
              //           style: OutlinedButton.styleFrom(
              //             backgroundColor: Colors.transparent,
              //             foregroundColor: Colors.grey,
              //             elevation: 0,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //             ),
              //             side: BorderSide.none,
              //             padding: const EdgeInsets.symmetric(vertical: 12),
              //           ),
              //           child: const Text('Cadastrar', style: TextStyle(fontWeight: FontWeight.bold)),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              
              // const SizedBox(height: 30),

              // 4. Campos de E-mail e Senha
              _buildTextField(
                label: 'E-mail',
                hint: 'seuemail@email.com',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                controller: _emailCtrl,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                label: 'Senha',
                hint: '*********',
                icon: _iconEye,
                obscureText: _obscureText,
                isPassword: true,
                controller: _passCtrl,
              ),

              // 5. Esqueceu sua senha?
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: TextButton(
              //     onPressed: () {},
              //     child: const Text(
              //       'Esqueceu sua senha?',
              //       style: TextStyle(color: Colors.blue, fontSize: 13),
              //     ),
              //   ),
              // ),

              const SizedBox(height: 10),

              // 6. Botão Entrar principal
              ElevatedButton(
                onPressed: _loading ? null : _handleLogin,
                style: _isFormValid ? ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ) : ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300, // Cor cinza claro quando desabilitado
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: _loading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        'Entrar',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
              ),

              const SizedBox(height: 30),

              // 7. Divisor "Ou entre com"
              // const Row(
              //   children: <Widget>[
              //     Expanded(child: Divider(color: Colors.grey)),
              //     Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 10.0),
              //       child: Text('Ou entre com', style: TextStyle(color: Colors.grey)),
              //     ),
              //     Expanded(child: Divider(color: Colors.grey)),
              //   ],
              // ),

              // const SizedBox(height: 30),

              // 8. Botões Google/Facebook
              // Row(
              //   children: <Widget>[
              //     Expanded(
              //       child: OutlinedButton.icon(
              //         onPressed: () {},
              //         icon: const Icon(Icons.abc, color: Colors.grey), // Substituir por ícone do Google
              //         label: const Text('Google', style: TextStyle(color: Colors.black)),
              //         style: OutlinedButton.styleFrom(
              //           padding: const EdgeInsets.symmetric(vertical: 12),
              //           side: const BorderSide(color: Colors.grey),
              //           shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(8),
              //           ),
              //         ),
              //       ),
              //     ),
              //     const SizedBox(width: 15),
              //     Expanded(
              //       child: ElevatedButton.icon(
              //         onPressed: () {},
              //         icon: const Icon(Icons.facebook, color: Colors.white), // Ícone do Facebook
              //         label: const Text('Facebook', style: TextStyle(color: Colors.white)),
              //         style: ElevatedButton.styleFrom(
              //           backgroundColor: const Color(0xFF1877F2), // Cor do Facebook
              //           padding: const EdgeInsets.symmetric(vertical: 12),
              //           elevation: 0,
              //           shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(8),
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),

              const SizedBox(height: 30),

              // 9. Link "Ainda não tem uma conta?"
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: <Widget>[
              //     const Text("Ainda não tem uma conta? "),
              //     InkWell(
              //       onTap: () {},
              //       child: const Text(
              //         "Cadastre-se",
              //         style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // Função auxiliar para construir os campos de texto
  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    bool isPassword = false,
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 15.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(color: Colors.grey, width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(color: Colors.grey, width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(color: Colors.blue, width: 1.5),
            ),
            suffixIcon: isPassword
                ? Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: 
                    IconButton(onPressed: _toggleObscureText, icon: Icon(icon, color: Colors.grey)),
                  )
                : Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: Icon(icon, color: Colors.grey),
                  ),
          ),
        ),
      ],
    );
  }

  Future<void> _handleLogin() async {
    final email = _emailCtrl.text.trim();
    final password = _passCtrl.text;
    
    if (email.isEmpty || password.isEmpty) {
      _showError('Preencha e-mail e senha.');
      return;
    }
    setState(() => _loading = true);
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final success = await authService.login(email, password);
      if (success) {
        Navigator.pushReplacementNamed(context, '/agenda_familiar');
      } else {
        _showError('E-mail ou senha inválidos.');
      }
    } catch (e) {
      _showError('Erro ao tentar fazer login.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }
}
