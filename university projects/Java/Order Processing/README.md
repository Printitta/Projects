# Order Processing

A Java console application that processes customer orders, applies loyalty discounts, calculates installment payments, and summarizes sales. Developed as University Group Project 1.

## Features

- Read products, installment plans, and customer orders from text files.
- Validate input records and report invalid entries.
- Calculate order totals, customer discounts, reward points, and installment interest.
- Display order details and summaries by product and customer.

## Technologies

Java, object-oriented programming, inheritance, collections, file I/O, and custom exceptions. No external libraries are required.

## Files

| File | Purpose |
| --- | --- |
| `NewMain.java` | Entry point and application classes |
| `products.txt` | Sample product catalog |
| `installments.txt` | Sample installment plans |
| `orders.txt` | Sample orders |
| `orders_errors.txt` | Alternative order data containing invalid records |
| `readme.txt.txt` | Original group credits |

## Run locally

Install a JDK (Java 17 or later is recommended). From this project's folder, run the following in macOS/Linux or Git Bash:

```sh
mkdir -p src/main/Java/Project1_6680091 out
cp products.txt src/main/Java/Project1_6680091/product.txt
cp installments.txt src/main/Java/Project1_6680091/installment.txt
cp orders.txt src/main/Java/Project1_6680091/order.txt
javac -d out NewMain.java
java -cp out Project1_6680091.NewMain
```

The preparation commands match the original hard-coded paths and singular filenames. Keep the working directory set to this project's folder. To try the error dataset, copy `orders_errors.txt` to `src/main/Java/Project1_6680091/order.txt` and run again.

## Coursework credits

This was a group university project. The original team credits are preserved in [readme.txt.txt](readme.txt.txt).
