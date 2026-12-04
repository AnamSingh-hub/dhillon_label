# DHILLON LABEL
### Fashion E-Commerce Web Application

**Developer:** Anam Singh  
**Project:** Full Stack E-Commerce Application  
**Framework:** Ruby on Rails 7.2  
**Database:** PostgreSQL  
**Status:** Development Complete

---

## 1. Project Overview

DHILLON LABEL is a fashion e-commerce web application developed using Ruby on Rails and PostgreSQL.

The application provides an online shopping experience where customers can browse fashion products, search by category, manage a shopping cart, create wishlists, place orders and submit product reviews.

The application also includes an administrator area for managing products.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Ruby | Programming language |
| Ruby on Rails 7.2 | Backend web framework |
| PostgreSQL | Relational database |
| HTML5 | Web page structure |
| CSS3 | Website styling |
| JavaScript | Frontend functionality |
| Devise | User authentication |
| Active Record | Database models and relationships |
| Git | Version control |
| Minitest | Automated testing |

## 3. Main Application Features

### Customer Features
- Customer registration and login
- Browse fashion products
- Browse products by category
- Search products by name and description
- View individual product details
- Add products to a shopping cart
- Update cart quantities
- Remove products from the cart
- Add products to a wishlist
- Checkout and create orders
- View previous orders
- Submit product ratings and reviews

### Administrator Features
- Administrator authentication
- View product listings
- Create new products
- Edit existing products
- Delete products
- Manage product information

## 4. Database Design

The application uses PostgreSQL to store its data.

Main database tables:

- Users
- Categories
- Products
- Orders
- Order Items
- Wishlist Items
- Reviews

### Database Relationships

- A user can have multiple orders.
- An order belongs to a user.
- An order can contain multiple order items.
- Each order item belongs to a product.
- A product belongs to a category.
- Users can save products through wishlist items.
- Users can submit reviews for products.

## 5. Project Structure

```text
dhillon_label/
│
├── app/
│   ├── controllers/
│   ├── models/
│   ├── views/
│   ├── helpers/
│   └── assets/
│       └── stylesheets/
│
├── config/
│   └── routes.rb
│
├── db/
│   ├── migrate/
│   ├── schema.rb
│   └── seeds.rb
│
├── public/
│   └── images/
│
├── test/
│   ├── controllers/
│   ├── models/
│   └── fixtures/
│
├── Gemfile
├── Gemfile.lock
└── README.md
```

## 6. Installation and Setup

### Requirements

- Ruby 3.3
- Rails 7.2
- PostgreSQL
- Bundler
- Node.js

### Step 1: Navigate to the project

```bash
cd ~/dhillon_label
```

### Step 2: Install dependencies

```bash
bundle install
```

### Step 3: Prepare the database

```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
```

### Step 4: Start the Rails server

```bash
bin/rails server -p 3001 -b 0.0.0.0
```

### Step 5: Open the application

Visit:

http://localhost:3001

## 7. Running Automated Tests

The project uses Rails Minitest.

Run the complete test suite:

```bash
bin/rails test
```

The last verified test result during development was:

```text
38 runs
62 assertions
0 failures
0 errors
0 skips
```

## 8. Git and Version Control

Git was used to manage project development and feature implementation.

The project includes separate feature branches for different functionalities.

Examples:

- feature/product-catalog
- feature/shopping-cart
- feature/product-search
- feature/wishlist
- feature/checkout
- feature/order-history
- feature/admin-products
- feature/product-reviews

### Useful Git Commands

```bash
git branch
git status
git log --oneline
git rev-list --count HEAD
```

The project reached 32 commits on the main branch during development.

## 9. Demonstration Guide

The following sequence can be used to demonstrate the application:

1. Open the DHILLON LABEL homepage.
2. Demonstrate administrator login.
3. Show product administration.
4. Browse products and categories.
5. Open an individual product page.
6. Demonstrate product search.
7. Add products to the shopping cart.
8. Update quantities and remove products.
9. Complete the checkout process.
10. Show order confirmation and order history.
11. Demonstrate customer authentication.
12. Show the database models and relationships.
13. Demonstrate model validations.
14. Show Git branches and commit history.
15. Run the automated test suite.

## 10. Conclusion

DHILLON LABEL demonstrates the development of a full-stack e-commerce application using Ruby on Rails and PostgreSQL.

The project brings together frontend design, backend functionality, database management, user authentication, shopping cart operations, order management, product administration and version control.

**Developed by Anam Singh**  
**DHILLON LABEL — Wear Your Identity.**