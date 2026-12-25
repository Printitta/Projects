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

Use **JDK 17 or later**. Open a terminal in this project's folder and run:

```sh
javac -d out NewMain.java
java -cp out orderprocessing.NewMain
```

The program reads `products.txt`, `installments.txt`, and `orders.txt` directly from this folder. No file copies or extra source folders are needed. To try the supplied error dataset, temporarily replace the contents of `orders.txt` with `orders_errors.txt`, then restore the original afterward.

The Java package is `orderprocessing`. Package names cannot contain spaces, so it uses the project name in lowercase without spaces. Keep the working directory set to `Order Processing` when running from a terminal or IDE.

## Coursework credits

This was a group university project. The original team credits are preserved in [readme.txt.txt](readme.txt.txt).
