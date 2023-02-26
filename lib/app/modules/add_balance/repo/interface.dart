import 'package:paystation/app/models/mfsPaymentType.dart';

abstract class MfsPaymentTypeRepositoryInterface {
  Future<List<MFSPaymentTypeModel>> getBusinessType();

  Future getPaymentCollectionUrl(
    String amount,
    String gateway,
  );
}
