/// UI string constants for the application.
/// All user-facing strings must be defined here.
/// NEVER hardcode strings in widgets.
library;

class AppStrings {
  // Splash Strings
  static const String appName = 'Dokani';

  // Onboarding Strings
  static const String onboarding = 'Onboarding';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';

  // Onboarding - Page 1
  static const String discoverProducts = 'Discover Products';
  static const String discoverProductsDesc =
      'Keep track of your pantry and create\nshopping lists automatically from your\nfavorite recipes.';

  // Onboarding - Page 2
  static const String fastDelivery = 'Fast Delivery';

  // Onboarding - Page 3
  static const String manageIngredients = 'Manage Ingredients';

  // Auth - Login
  static const String welcomeBack = 'Welcome back';
  static const String pleaseSignIn = 'Please sign in to continue';
  static const String signIn = 'Sign In';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signUp = 'Sign up';

  // Auth - Register
  static const String createAccount = 'Create an account';
  static const String pleaseSignUp = 'Please sign up to continue';
  static const String fullName = 'Full Name';
  static const String confirmPassword = 'Confirm Password';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String logIn = 'Log in';

  // Auth - Forgot Password
  static const String forgotPassword = 'Forgot Password';
  static const String enterEmailReset = 'Enter your email to reset password';
  static const String sendResetLink = 'Send Reset Link';
  static const String backToLogin = 'Back to login';

  // Auth - Common
  static const String emailAddress = 'Email Address';
  static const String password = 'Password';
  static const String forgotPasswordQ = 'Forgot Password?';
  static const String orSignInWith = 'Or Sign in with';
  static const String orSignUpWith = 'Or Sign up with';
  static const String continueWithGoogle = 'Continue with Google';
  static const String continueWithFacebook = 'Continue with Facebook';
  static const String continueWithApple = 'Continue with Apple';

  // ========== Home Screen Strings ==========
  static const String home = 'Home';
  static const String searchProducts = 'Search products...';
  static const String inStock = 'In Stock';
  static const String remove = 'Remove';
  static const String addProduct = 'Add Product';
  static const String profile = 'Profile';

  // Bottom Navigation
  static const String homeTab = 'Home';
  static const String addTab = 'Add';
  static const String profileTab = 'Profile';

  // Placeholders
  static const String addProductPlaceholder = 'Add Product Screen - Coming Soon';
  static const String profilePlaceholder = 'Profile Screen - Coming Soon';

  // ========== Add Product Screen Strings ==========
  static const String addNewProduct = 'Add New Product';
  static const String fillProductDetails = 'Fill in the details to share Product.';
  static const String uploadProductImage = 'Upload Product Image';
  static const String dragAndDropOrBrowse = 'Drag and drop or click to browse';
  static const String productTitle = 'Product Title';
  static const String titleHint = 'e.g. Classic Vegan Lasagna';
  static const String description = 'Description';
  static const String descriptionHint = 'Briefly describe what makes this recipe special...';
  static const String category = 'Category';
  static const String selectCategory = 'Select a category';
  static const String price = 'Price (\$)';
  static const String discount = 'Discount (%)';
  static const String initialRating = 'Initial Rating';
  static const String stockCount = 'Stock Count';
  static const String saveProduct = 'Save Product';

  // Image Picker
  static const String chooseFromGallery = 'Choose from Gallery';
  static const String takePhoto = 'Take Photo';
  static const String cancel = 'Cancel';
  static const String selectImageSource = 'Select Image Source';
  static const String camera = 'Camera';
  static const String gallery = 'Gallery';
}

class AppErrors {
  // Validation Errors
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort = 'Password must be at least 8 characters';
  static const String passwordWeak = 'Password must contain uppercase, lowercase, number, and special character';
  static const String passwordMismatch = 'Passwords do not match';
  static const String nameRequired = 'Name is required';
  static const String nameTooShort = 'Name must be at least 2 characters';
  static const String nameInvalid = 'Name can only contain letters and spaces';

  // Product Validation Errors
  static const String productTitleRequired = 'Title is required';
  static const String descriptionRequired = 'Description is required';
  static const String priceRequired = 'Price is required';
  static const String priceInvalid = 'Enter a valid price';
  static const String discountRequired = 'Discount is required';
  static const String discountInvalid = 'Enter 0-100';
  static const String ratingRequired = 'Rating is required';
  static const String ratingInvalid = 'Enter 0-5';
  static const String stockRequired = 'Stock is required';
  static const String stockInvalid = 'Enter a valid number';

  // Network Errors
  static const String networkError = 'Network error. Please check your connection';
  static const String serverError = 'Server error. Please try again later';
  static const String unauthorized = 'Unauthorized access';
  static const String unknownError = 'An unknown error occurred';
}
