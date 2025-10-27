# 🛒 Online Shopping Cart System in Dart

This program simulates a dynamic online shopping cart system, applying various pricing rules like filtering, percentage discounts, and tax calculation. It serves as a practical example of **functional programming concepts** in Dart, specifically utilizing **anonymous**, **higher-order**, and **recursive** functions. 🚀

---

## 🎯 Concepts Demonstrated

| Concept | File Location | Description |
| :--- | :--- | :--- |
| **Anonymous Function** | Inside `main()` (using `where`) | Used to **filter items** by removing all prices below a minimum threshold ($10). |
| **Higher-Order Function** | `applyDiscount` function | Accepts another function (`discountFn`) as an argument to apply a percentage reduction to every item in the list. |
| **Fold / Reduce** | Inside `calculateTotal` | Used to efficiently **sum** the prices of all items in the list. |
| **Optional/Default Parameter** | `calculateTotal` function | Demonstrates an optional parameter for tax (`[double taxPercent = 0]`). |
| **Recursive Function** | `calculateFactorialDiscount` | Used to compute a unique discount percentage based on the **factorial** of the filtered item count. |

---

## 📋 Steps and Calculations Implemented

The `main()` function executes the following steps in sequence to arrive at the final price:

1.  **Filter Items**: Removes all initial item prices less than **$10** using an anonymous function within `List.where()`.
2.  **Apply Discount (Higher-Order)**: Applies a standard **10%** discount to all remaining items using the `applyDiscount` higher-order function.
3.  **Calculate Total (Tax)**: Calculates the sum of the discounted prices and adds an **8% tax** using the `calculateTotal` function.
4.  **Factorial Discount (Recursive)**: Calculates an extra discount percentage based on the **factorial of the item count** (number of filtered items).
5.  **Final Price**: Applies the factorial discount to the total calculated in step 3 and displays the final price.

---

## ▶️ How to Run

1.  Save the provided code into a file named **`shopping_cart.dart`**.
2.  Ensure you have the Dart SDK installed.
3.  Execute the file from your terminal:

```bash
dart shopping_cart.dart