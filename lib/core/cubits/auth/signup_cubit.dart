import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../services/auth/auth_service.dart';
import '../../../services/auth/dto/login_request.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthService _authService;

  SignupCubit({required AuthService authService})
      : _authService = authService,
        super(const SignupState.initial());

  Future<void> signup({
    required String username,
    required String password,
    required String loginType,
    String? email,
    String? phone,
    String? accessToken,
  }) async {
    emit(const SignupState.loading());

    try {
      final request = LoginRequest(
        username: username,
        password: password,
        loginType: loginType,
        email: email,
        phone: phone,
        accessToken: accessToken,
      );

      final response = await _authService.login(request);

      // TODO: 토큰 저장 로직 구현

      emit(const SignupState.success());
    } catch (e) {
      emit(SignupState.error(e.toString()));
    }
  }
}
