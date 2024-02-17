import 'package:paystation/app/models/businessTypeModel.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';

abstract class SignupRepositoryInterface {
  Future<List<BusinessTypeModel>> getBusinessType();

  Future<List<DistrictModel>> getdistrictType();

  Future<List<ThanaModel>> getThana(dynamic id);

  Future<List<UnionModel>> getUnion(dynamic thanaId);

  ///User Registration api call
  Future userRegistration(userModel);
}
