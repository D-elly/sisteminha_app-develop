import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/helpers/loader.dart';
import '../../../core/ui/helpers/messages.dart';
import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../../core/ui/widgets/sisteminha_app_header.dart';
import 'login_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with Loader, Messages {
  final _formKey = GlobalKey<FormState>();
  final _emailEC = TextEditingController();
  final _passwordEC = TextEditingController();
  final _emailFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    context.read<LoginController>().addListener(() {
      final loginController = context.read<LoginController>();

      final isSuccess = loginController.isSuccess;
      final error = loginController.error;
      final hasInfo = loginController.hasInfo;
      final infoMesseger = loginController.infoMesseger;
      final loading = loginController.loading;

      if (loading) {
        showLoader();
      } else {
        hideLoader();
      }

      if (hasInfo) {
        showInfo(infoMesseger!);
      }

      if (isSuccess) {
      } else if (error != null && error.isNotEmpty) {
        showError(error);
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _emailEC.dispose();
    _passwordEC.dispose();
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
                  height: context.percentHeight(.131),
                ),
                const SisteminhaAppHeader(
                  title: 'Bem vindo(a),',
                  subtitle: 'Faça login para continuar!',
                ),
                const SizedBox(
                  height: 24,
                ),
                SisteminhaAppTextformField(
                  label: 'E-mail',
                  hintText: 'Digite seu e-mail',
                  focusNode: _emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailEC,
                  validator: Validatorless.multiple([
                    Validatorless.required('E-mail obrigatório'),
                    Validatorless.email('E-mail inválido'),
                  ]),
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
                        6, 'Senha deve conter pelo menos 6 caracteres'),
                  ]),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      if (_emailEC.text.isNotEmpty) {
                        context
                            .read<LoginController>()
                            .forgotPassword(_emailEC.text);
                      } else {
                        _emailFocus.requestFocus();
                        showInfo('Digite um e-mail para recuperar a senha');
                      }
                    },
                    child: Text(
                      'Esqueceu a senha?',
                      style: TextStyles.i.textStyleLoginPage.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                SisteminhaAppButton(
                  onPressed: () {
                    final formValid =
                        _formKey.currentState?.validate() ?? false;

                    if (formValid) {
                      context
                          .read<LoginController>()
                          .login(_emailEC.text, _passwordEC.text);
                    }
                  },
                  label: 'Entrar',
                  width: context.screenWidth,
                  borderSide: BorderSide(
                    color: ColorsApp.i.green400,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Primeira vez aqui?',
                      style: TextStyles.i.textStyleLoginPage,
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/register/page1');
                      },
                      child: Text(
                        'Cadastre-se',
                        style: TextStyles.i.textStyleLoginPage.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
