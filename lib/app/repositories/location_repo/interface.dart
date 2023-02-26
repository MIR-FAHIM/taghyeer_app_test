import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/division_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';

abstract class LocationRepositoryInterface {
  Future<List<DivisionModel>> getDivisions();

  Future<List<DistrictModel>> getDistrict(String divisionId);

  Future<List<ThanaModel>> getThana(String districtId);

  Future<List<UnionModel>> getUnion(String thanaId);
}
