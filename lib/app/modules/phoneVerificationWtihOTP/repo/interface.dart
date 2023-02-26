
abstract class OTPRepositoryInterface {
  Future otpSend(String mobileNumber);

  Future verifyOTP(String mobileNumber, String otp);

  Future verifyOTPWithNID(
      String mobileNumber, String otp, String nidNumber, String dob);
}
