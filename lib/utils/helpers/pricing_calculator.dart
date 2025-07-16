class OPricingCalculator {
  /// -- Calculate Price based on tax and shipping
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;

    double shippingCost = getShippingCost(location);

    double totalPrice = productPrice + taxAmount + shippingCost;
    return totalPrice;
  }

  /// -- Calculate shipping cost
  static String calculateShippingCost(double productPrice, String location) {
    double shippingCost = getShippingCost(location);
    // if (productPrice > 100) {
    //   shippingCost = 0; // Free shipping for orders over $100
    // }
    return shippingCost.toStringAsFixed(2);
  }

  /// -- Calculate Tax
  static String calculateTax(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    return taxAmount.toStringAsFixed(2);
  }

  static double getTaxRateForLocation(String location) {
    // Example tax rates for different locations
    // Map<String, double> taxRates = {
    //   'US': 0.07, // 7% tax
    //   'EU': 0.20, // 20% tax
    //   'UK': 0.20, // 20% tax
    //   'CA': 0.13, // 13% tax
    // };
    // return taxRates[location] ?? 0.0; // Default to 0% if location not found
    return 0.14;
  }

  static double getShippingCost(String location) {
    // Example shipping costs for different locations
    // Map<String, double> shippingCosts = {
    //   'US': 5.99, // $5.99 shipping
    //   'EU': 9.99, // $9.99 shipping
    //   'UK': 7.99, // $7.99 shipping
    //   'CA': 8.99, // $8.99 shipping
    // };
    // return shippingCosts[location] ?? 0.0; // Default to $0 if location not found
    return 50.00;
  }

  /// Sum all cart values and return the total price
  // static double calculateCartTotal(CartModel cart) {
  //   return cart.items.map((e) => e.price).fold(0, (previousPrice, currentPrice) => previousPrice + (currentPrice ?? 0));
  // }
}
