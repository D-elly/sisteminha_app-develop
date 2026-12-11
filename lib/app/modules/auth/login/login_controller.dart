import '../../../core/logger/app_logger.dart';
import '../../../core/notifier/default_change_notifier.dart';
import '../../../exceptions/auth_exception.dart';
import '../../../services/user/user_service.dart';

class LoginController extends DefaultChangeNotifier {
  final UserService _userService;
  final AppLogger _logger;

  String? infoMesseger;

  LoginController({
    required UserService userService,
    required AppLogger logger,
  })  : _userService = userService,
        _logger = logger;

  bool get hasInfo => infoMesseger != null;

  Future<void> login(String email, String password) async {
    _logger.d("Iniciando login para o email: $email");

    try {
      showLoadingAndResetState();

      infoMesseger = null;

      notifyListeners();

      final user = await _userService.login(email, password);

      if (user != null) {
        _logger.i("Login bem-sucedido para o email: $email");

        success();
      } else {
        _logger.w(
            "Falha no login: usuário ou senha inválidos para o email: $email");

        setError('Usuário ou senha inválidos');
      }
    } on AuthException catch (e, s) {
      _logger.e(
        "Erro de autenticação ao realizar login",
        error: e,
        stackTrace: s,
      );

      setError(e.message);
    } catch (e, s) {
      _logger.e("Erro inesperado ao realizar login", error: e, stackTrace: s);

      setError('Erro ao realizar login');
    } finally {
      hideLoading();
      notifyListeners();
    }
  }

  Future<void> forgotPassword(String email) async {
    _logger.d("Solicitando reset de senha para o email: $email");

    try {
      showLoadingAndResetState();

      infoMesseger = null;

      notifyListeners();

      await _userService.forgotPassword(email);

      infoMesseger = 'Reset de senha enviado para seu e-mail';

      _logger.i("Reset de senha enviado com sucesso para $email");
    } on AuthException catch (e, s) {
      _logger.e("Erro de autenticação ao resetar senha",
          error: e, stackTrace: s);

      setError(e.message);
    } catch (e, s) {
      _logger.e("Erro inesperado ao resetar senha", error: e, stackTrace: s);

      setError('Erro ao resetar a senha');
    } finally {
      hideLoading();
      notifyListeners();
    }
  }
}
