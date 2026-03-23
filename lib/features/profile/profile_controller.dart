import 'profile_model.dart';

class ProfileController {
  final ProfileModel model;
  ProfileController(this.model);

  void setName(String value) => model.name = value;
  void setAge(String value) => model.age = int.tryParse(value) ?? 0;
}
