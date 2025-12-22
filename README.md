# Billing System (Ruby on Rails)

This project is a simple Billing System developed using Ruby on Rails.
It helps a shopkeeper generate customer bills, calculate taxes, manage
cash denominations available in the shop, return balance efficiently,
and send bill details to customers via email.

---

## Project Overview

The Billing System allows a shopkeeper to:
- Create a bill for a customer using their email
- Add multiple products dynamically with quantities
- Automatically calculate tax and total amount
- Handle rounding of the final bill amount
- Calculate and return balance using available cash denominations
- Maintain a history of customer bills
- Send an email notification once a bill is generated

---

## Features Implemented

### 1. Product and Billing
- Products have:
  - Unique product code
  - name
  - Price
  - Tax percentage
- A bill can contain multiple products
- Quantity-based price calculation
- Tax calculated per product
- Total tax and total bill amount calculated automatically

### 2. Customer Management
- Customer is identified uniquely using email
- Bills are associated with customers
- Each customer can view their previous purchases

### 3. Cash Denomination Management
- Shop maintains available cash denominations
- Only available notes are shown while creating a bill
- Balance to be returned is calculated after rounding down the total bill
- Returned balance is broken into optimal denominations
- Denomination availability is updated after every bill

### 4. Bill Summary Page
- Displays:
  - Customer email
  - Purchased items
  - Price, tax, and total per item
  - Total amount without tax
  - Total tax payable
  - Rounded total
  - Balance returned to customer
  - Returned denominations

### 5. Email Notification
- An email is sent to the customer after bill generation
- Email contains:
  - Bill number
  - Bill Items along with thier price, and tax
  - Total amount
  - Paid amount
  - Returned amount
- Email delivery is handled asynchronously

### 6. Previous Purchases
- View all bills generated in the system
- View all bills of a specific customer
- Each bill has a detailed summary page

---

## Assumptions

- Product codes are unique.
- Customer email uniquely identifies a customer.
- Tax percentage is applied per product.
- Final bill amount is rounded down before balance calculation.
- Balance is returned only if paid amount is greater than or equal to 
 total.
- Only available denominations are used for returning balance.
- Denomination count is reduced after each bill generation.

---

## Tech Stack

- Ruby 3.2.0
- Ruby on Rails 8.1.1
- Database: Postgresql (development)
- Action Mailer for email delivery
- ERB templates for views
- JavaScript for dynamic form fields

---

## Setup Instructions

1. Clone the repository
2. Install dependencies:
   ```bash
   bundle install
3. Create and setup database:
    rails db:create
    rails db:migrate
    rails db:seed
4. Start the server:
5. rails server
6. Open the application in browser: http://localhost:3000
