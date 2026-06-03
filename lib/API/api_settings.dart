class ApiSettings {
  static const String baseUrl = "https://findmedecine.com/";
  static const String apiUrl = "${baseUrl}api/";

  /// Auth
  static const String login = "${apiUrl}auth/login";
  static const String register = "${apiUrl}auth/register";
  static const String deleteAccount = "${apiUrl}auth/delete-account";
  static const String userToken = "${apiUrl}profile/update-fcm-token";
}
