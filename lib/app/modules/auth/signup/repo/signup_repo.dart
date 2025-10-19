import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/businessTypeModel.dart';
import 'package:paystation/app/models/district_model.dart';
import 'package:paystation/app/models/thana_model.dart';
import 'package:paystation/app/models/union_model.dart';
import 'package:paystation/app/modules/auth/signup/repo/interface.dart';


class SignupRepository implements SignupRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future<List<BusinessTypeModel>> getBusinessType() async {
    var headers = {'token': 'sgPTbDLPpCNUcs3BYUg3Gmk8MOiMcGB3tSiEFcDd'};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.businessType, {}, headers);

    print('user number: ${response}');

    return List.from(response.map((item) => BusinessTypeModel.fromJson(item)));
  }

  @override
  Future<List<DistrictModel>> getdistrictType() async {
    // var headers = {'token': 'mCSBThHZH1tJxQJi4ifBdIDjTxFD0GBLFd6QpV1i'};
    print('District ___________hle');

    try{
      final response = await _apiManagerInterface.postAPICall(ApiClient.districtType, {});

      print('Response content: $response');

      return List.from(response.map((item) => DistrictModel.fromJson(item)));
    }catch(e){
      throw Exception('Failed to load data *****: $e');
    }



  }

  @override
  Future<List<ThanaModel>> getThana(dynamic id) async {
    // var headers = {'token': 'mCSBThHZH1tJxQJi4ifBdIDjTxFD0GBLFd6QpV1i'};
    Map district_id = {'district_id': id};

    final response = await _apiManagerInterface.postAPICall(ApiClient.thanaUrlType, district_id);

    print('thana: ${response}');

    return List.from(response.map((item) => ThanaModel.fromJson(item)));
  }

  @override
  Future<List<UnionModel>> getUnion(dynamic thanaId) async {
    Map location = {'upazilla_id': thanaId};

    final response = await _apiManagerInterface.postAPICall(ApiClient.unionUrlType, location);

    print('union: ${response}');
    return List.from(response.map((item) => UnionModel.fromJson(item)));
  }

  ///User Registration api call
  @override
  Future userRegistration(userModel) async {
    final _response = await _apiManagerInterface.postAPICall(ApiClient.registration, userModel);

    print('user registration: ${_response['Status']}');
    return _response;
  }

  @override
  Future nidUploadWithoutPass(userModel) async {
    final _response = await _apiManagerInterface.postAPICall(ApiClient.uploadNidImage, userModel);

    print('nid upload : ${_response['Status']}');
    return _response;
  }
  Future updatePass(userModel) async {
    final _response = await _apiManagerInterface.postAPICall(ApiClient.updatePass, userModel);

    print('nid upload : ${_response['Status']}');
    return _response;
  }
}
