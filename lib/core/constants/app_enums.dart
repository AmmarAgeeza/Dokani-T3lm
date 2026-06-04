/// Status enum for tracking request states across the app.
enum RequestState { initial, loading, success, error }

/// Product category enum for product classification.
enum ProductCategory {
  vegetables('Vegetables'),
  fruits('Fruits'),
  dairy('Dairy'),
  bakery('Bakery'),
  meatPoultry('Meat & Poultry'),
  seafood('Seafood'),
  pantryStaples('Pantry Staples'),
  snacks('Snacks'),
  frozen('Frozen'),
  organic('Organic'),
  other('Other');

  final String displayName;
  const ProductCategory(this.displayName);
}
