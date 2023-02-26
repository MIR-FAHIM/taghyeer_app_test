import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';

abstract class NumberCheckRepositoryInterface {
  Future checkNumberDuplicacy(String mobileNumber);
}
