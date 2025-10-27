void main() {
  // Sample list of item prices
  List<double> prices = [5, 12, 25, 8, 30, 15];

  // 1. Filter out items below $10 using an anonymous function
  List<double> filteredPrices = prices.where((price) => price >= 10).toList();

  // 2. Define a discount function (e.g., 10% discount)
  double discountPercent = 10;

  double discountFunction(double price) => price * (1 - discountPercent / 100);

  // 3. Apply discount using higher-order function
  List<double> discountedPrices = applyDiscount(filteredPrices, discountFunction);

  // 4. Calculate total price with optional tax (e.g., 8%)
  double taxPercent = 8;
  double totalWithTax = calculateTotal(discountedPrices, taxPercent);

  // 5. Calculate factorial discount based on item count (number of filtered items)
  int itemCount = discountedPrices.length;
  double factorialDiscountPercent = calculateFactorialDiscount(itemCount);

  print('Factorial discount percentage: $factorialDiscountPercent%');

  // 6. Apply factorial discount on the total price after tax
  double finalPrice = totalWithTax * (1 - factorialDiscountPercent / 100);

  // Display final price rounded to 2 decimals
  print('Final price after all discounts and tax: \$${finalPrice.toStringAsFixed(2)}');
}

// Higher-order function: applies a discount function to each price
List<double> applyDiscount(List<double> prices, double Function(double) discountFn) {
  return prices.map(discountFn).toList();
}

// Function to calculate total price with optional tax (default 0)
double calculateTotal(List<double> prices, [double taxPercent = 0]) {
  double sum = prices.fold(0, (prev, price) => prev + price);
  return sum * (1 + taxPercent / 100);
}

// Recursive function to calculate factorial discount percent based on item count
double calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}