import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import 'register_controller.dart';
import 'widgets/image_avatar.dart';
import '../../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../../core/ui/widgets/sisteminha_app_header.dart';

class RegisterPage1 extends StatefulWidget {
  const RegisterPage1({super.key});

  @override
  State<RegisterPage1> createState() => _RegisterPage1State();
}

class _RegisterPage1State extends State<RegisterPage1> {
  final _formKey = GlobalKey<FormState>();
  final _nameEC = TextEditingController();
  final _passwordEC = TextEditingController();
  final _confirmPasswordEC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _nameEC.dispose();
    _passwordEC.dispose();
    _confirmPasswordEC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: context.percentHeight(.0583),
                ),
                const SisteminhaAppHeader(
                  title: 'Cadastre-se,',
                  subtitle: 'Preencha os dados abaixo!',
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 24),
                  height: 6,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.white,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ColorsApp.i.primary,
                      ),
                      value: 0.5,
                    ),
                  ),
                ),
                const Align(
                  alignment: Alignment.center,
                  child: ImageAvatar(),
                ),
                const SizedBox(
                  height: 16,
                ),
                SisteminhaAppTextformField(
                  label: 'Nome',
                  hintText: 'Digite seu nome',
                  controller: _nameEC,
                  validator: Validatorless.required('Nome obrigatório'),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Senha',
                  hintText: 'Digite sua senha',
                  obscureText: true,
                  controller: _passwordEC,
                  validator: Validatorless.multiple([
                    Validatorless.required('Senha obrigatória'),
                    Validatorless.min(
                        6, 'Senha deve ter pelo menos 6 caracteres'),
                  ]),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Confirmação de senha',
                  hintText: 'Digite sua senha novamente',
                  obscureText: true,
                  controller: _confirmPasswordEC,
                  validator: Validatorless.multiple([
                    Validatorless.required('Confirmação de senha obrigatória'),
                    Validatorless.compare(
                        _passwordEC, 'Senha diferente de confirma senha'),
                  ]),
                ),
                const SizedBox(
                  height: 24,
                ),
                SisteminhaAppButton(
                  onPressed: () {
                    final formValid =
                        _formKey.currentState?.validate() ?? false;

                    if (formValid) {
                      final registerController =
                          context.read<RegisterController>();

                      registerController.name = _nameEC.text;
                      registerController.password = _passwordEC.text;

                      Navigator.of(context).pushNamed('/register/page2');
                    }
                  },
                  labelAndIcon: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Próximo'),
                      SizedBox(
                        width: 16,
                      ),
                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  width: context.screenWidth,
                  height: 56,
                  backgroundColor: ColorsApp.i.secondary,
                  foregroundColor: Colors.white,
                  borderSide: BorderSide(
                    color: ColorsApp.i.blue400,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
