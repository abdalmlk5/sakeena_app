// NOTE:
//
// All app strings must be added here only.
// Follow clear naming (camelCase) and group by feature/screen.
// Avoid duplicating strings anywhere else in the app.
// Keep text consistent, readable, and reusable.

abstract class AppStrings {
  // Common
  static const String success = 'Success';
  static const String fieldRequired = 'This field is required';

  // Auth - General
  static const String email = 'Email Address';
  static const String password = 'Password';
  static const String login = 'Login';
  static const String register = 'Register';
  static const String fullName = 'Full Name';

  // Login Screen
  static const String welcomeBack = 'Welcome back to Sakeena';
  static const String loginSubtitle =
      'Log in to experience a peaceful spiritual journey';
  static const String forgotPassword = 'Forgot Password?';
  static const String resetPassword = 'Reset Password';
  static const String forgotPasswordSubtitle =
      'Enter your email to receive a password reset link';
  static const String passwordResetEmailSent =
      'Password reset email sent successfully';
  static const String loginWithGoogle = 'Login with Google';
  static const String or = 'or';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signupNow = "Sign up now";

    // App-wide
    static const String appName = 'Sakeena';
    static const String emailHint = 'example@email.com';
    static const String passwordHint = '••••••••';
    static const String userFallback = 'User';
    static const String nameHint = 'Your full name';

    // Success messages
    static const String loginSuccess = 'Logged in successfully';
    static const String registerSuccess = 'Account created successfully';

  // Register Screen
  static const String createAccount = 'Create New Account';
  static const String registerSubtitle =
      'Join us to start your peaceful and spiritual journey';
  static const String alreadyHaveAccount = 'Already have an account? ';

  // Error messages
  static const String someThingWentWrong = 'Something went wrong';
  static const String connectionTimeout =
      "Connection timed out. Please check your internet and try again.";
  static const String sendTimeout =
      "Request timed out while sending data. Please try again.";
  static const String receiveTimeout =
      "Server took too long to respond. Please try again.";
  static const String requestCancelled = "The request was cancelled.";
  static const String noInternetConnection =
      "No internet connection. Please check your network.";
  static const String unexpectedError =
      "An unexpected error occurred. Please try again later.";
  static const String unknownError =
      "An unknown error occurred. Please try again.";
  static const String invalidRequest =
      "Invalid request. Please check your input.";
  static const String authFailed =
      "Authentication failed. Please log in again.";
  static const String forbidden =
      "You don't have permission to perform this action.";
  static const String notFound = "The requested resource was not found.";
  static const String serverError =
      "Our servers are currently experiencing issues. Please try again later.";
  static const String defaultError = "Oops! Something went wrong.";
  static const String defaultErrorTryAgain =
      "Oops! Something went wrong. Please try again.";
  static const String unexpectedErrorTryAgain =
      "An unexpected error occurred. Please try again.";
  static const String userAlreadyExists =
      'This account already exists. Please try logging in or use a different email/phone.';
  static const String invalidGender = 'Please select a valid gender.';
  static const String invalidPhoneFormat =
      'Invalid phone number format. Please check and try again.';
  static const String userNotFound = 'No account found with this email.';
  static const String wrongPassword = 'Incorrect password. Please try again.';
  static const String emailAlreadyInUse =
      'This email is already in use by another account.';
  static const String weakPassword =
      'Password is too weak. Please choose a stronger password.';

  // Validation messages
  static const String emailRequired = 'Email is required';
  static const String invalidEmail = 'Enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort =
      'Password must be at least 8 characters';
  static const String passwordLowercase =
      'Password must contain at least one lowercase letter';
  static const String passwordUppercase =
      'Password must contain at least one uppercase letter';
  static const String passwordNumber =
      'Password must contain at least one number';
  static const String passwordNotMatched = 'Password not matched';
  static const String confirmPasswordRequired = 'Please confirm your password';
  static const String usernameRequired = 'Username is required';
  static const String usernameTooShort =
      'Username must be at least 3 characters';
  static const String usernameInvalid =
      'Only letters, numbers and underscore allowed';
  static const String firstNameRequired = 'First name is required';
  static const String lastNameRequired = 'Last name is required';
  static const String nameTooShort = 'Must be at least 3 characters';
  static const String nameNoNumbers = 'Name must not contain numbers';
  static const String phoneRequired = 'Phone number is required';
  // Home Screen
  static const String home = 'Home';
  static const String welcomeMessage = 'Welcome to Sakeena';
    static const String logout = 'Logout';
    static const String logoutSuccess = 'Logged out successfully';
    static const String signInAborted = 'Sign in aborted by user';
}
