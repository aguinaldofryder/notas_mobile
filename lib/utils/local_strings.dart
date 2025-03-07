import 'package:notas/data/models/language_model.dart';
import 'package:notas/utils/images.dart';

class LocalStrings {
  static const String appName = "Flutex";

  static List<LanguageModel> appLanguages = [
    LanguageModel(
        languageFlag: MyImages.english,
        languageName: "English",
        countryCode: "US",
        languageCode: "en"),
    LanguageModel(
        languageFlag: MyImages.arabic,
        languageName: "العربية",
        countryCode: "SA",
        languageCode: "ar"),
    LanguageModel(
        languageFlag: MyImages.spanish,
        languageName: "Spanish",
        countryCode: "ES",
        languageCode: "es"),
    LanguageModel(
        languageFlag: MyImages.frensh,
        languageName: "French",
        countryCode: "FR",
        languageCode: "fr"),
    LanguageModel(
        languageFlag: MyImages.german,
        languageName: "Deutsch",
        countryCode: "DE",
        languageCode: "de"),
    LanguageModel(
        languageFlag: MyImages.hindi,
        languageName: "Hindi",
        countryCode: "HI",
        languageCode: "hi"),
  ];

  // Operations
  static const String isRequired = "is required";
  static const String chooseFile = "Choose File";
  static const String copy = "Copy";
  static const String view = "View";
  static const String viewAll = "View All";
  static const String edit = "Edit";
  static const String submit = "Submit";
  static const String update = "Update";
  static const String dataNotFound = "Data not found";
  static const String seeAll = "See All";
  static const String showMore = "Show More";
  static const String more = "More";
  static const String status = "Status";
  static const String selectStatus = "Select Status";
  static const String complete = "Completed";
  static const String confirm = "Confirm";
  static const String cancel = "Cancel";
  static const String success = "success";
  static const String fieldErrorMsg = "Please fill out this field";
  static const String requestSuccess = "Request Success";
  static const String badResponseMsg = "Bad Response Format!";
  static const String serverError = "Server Error";
  static const String unAuthorized = "Unauthorized";
  static const String somethingWentWrong = "Something went wrong";
  static const String noInternet = "No internet connection";
  static const String noDataFound = "Sorry!\n No Data Found";
  static const String yes = "Yes";
  static const String no = "No";
  static const String retry = "Retry";
  static const String error = "Error";

  // Login Screen
  static const String password = "Senha";
  static const String passwordHint = "Enter password";
  static const String rememberMe = "Lembre de mim";
  static const String forgotPassword = "Esqueceu sua senha?";
  static const String forgotPasswordTitle = "Forgot Password";
  static const String forgotPasswordDesc = "Enter your email below to receive a password reset verification code";
  static const String signIn = "Entrar";
  static const String login = "Login";
  static const String loginDesc = "Login to your account";
  static const String email = "E-mail";
}