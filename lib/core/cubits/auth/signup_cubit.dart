import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/auth_service.dart';
import '../../models/auth/signup_request.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthService _authService;

  SignupCubit({required AuthService authService})
      : _authService = authService,
        super(const SignupState.initial());

  Future<void> signup({
    required String username,
    required String password,
    required String nickname,
    required String loginType,
    String? email,
    String? phone,
  }) async {
    emit(const SignupState.loading());

    try {
      final request = SignupRequest(
        username: username,
        password: password,
        nickname: nickname,
        loginType: loginType,
        email: email,
        phone: phone,
      );

      final response = await _authService.signup(request);

      // TODO: 토큰 저장 로직 구현

      emit(const SignupState.success());
    } catch (e) {
      emit(SignupState.error(e.toString()));
    }
  }
}
