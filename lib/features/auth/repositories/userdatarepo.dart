import 'package:khomo/features/auth/models/user_model.dart';
import 'package:khomo/features/auth/services/auth_service.dart';

class Userdatarepo {
  final authService = AuthService();

  Future<UserModel?> getUserProfile()async{
    try{
      final res = await  authService.getUserProfile();
      if(res == null){
        return null;
      }
      return UserModel.fromJson(res);
    }catch(e){
      rethrow;
    }
  }

  Future createProfile(String name, String role, String phone)async{
    try{
      await authService.createProfile(name, role, phone);
    }catch(e){
      rethrow;
    }
  }
}