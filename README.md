# MUNA MASAKA Premium Grocery Shopping

A Flask and SQLite grocery e-commerce application branded **MUNA MASAKA – Premium Grocery Shopping**. The interface uses a bright agricultural palette and is designed for Ugandan grocery shopping, including matoke, seasonal grasshoppers (nsenene), fresh produce and household groceries.

## Included capabilities

### Customer storefront
- Responsive home page, product catalogue, category browsing and search.
- Product details, current price and stock availability.
- Shopping trolley: add products, update quantities, remove items and view totals.
- Customer registration and sign-in with password hashing.
- Customer order history and order details.
- Checkout with delivery or collection selection and a chosen payment method.
- Pending transaction references for order reconciliation.
- Contact form that creates customer-care tickets.
- Privacy notice and shopping terms pages.
- Telephone/WhatsApp contact: **0788 278 808**.
- Instagram: https://www.instagram.com/ugxclusive/

### Management area
- Administrator, manager and staff roles.
- Administrator can create and suspend staff accounts.
- Product catalogue management, pricing, visibility and stock updates.
- Order management and fulfilment status.
- Customer list for authorised managers and administrators.
- Supplier directory.
- Batch/lot receipt and expiry-date records. Batch quantities are allocated oldest-expiry-first when available and restored if an order is cancelled.
- Customer-care ticket queue and status updates.
- Sales summaries, paid-order reporting and CSV order export.
- Management activity log.
- Low-stock and approaching-expiry indicators in the dashboard.

### Application protections
- Password hashes (Werkzeug).
- CSRF tokens for POST forms.
- Parameterised SQLite queries.
- Session cookie HttpOnly and SameSite settings; optional Secure cookie flag.
- Security response headers and no-store headers for management/account pages.
- Server-side role checks for management operations.
- Input validation for key order, product and stock operations.

## Requirements
- Windows 10/11, macOS or Linux.
- Python 3.10 or newer (Python 3.11/3.12 recommended).
- Internet connection for installing Flask and loading externally hosted Unsplash images / Google Fonts.

## Windows installation

For a guided first setup, extract the ZIP and double-click `FIRST_TIME_SETUP_WINDOWS.bat`. It creates a virtual environment, installs Flask, asks you to create the first administrator account, and starts the local website. Edit the local secret value inside both `.bat` files and use the same value in each. This shortcut is for local testing only.

To start the website on later days, double-click `RUN_WEBSITE_WINDOWS.bat`.

For manual installation, follow these steps:

1. Extract the ZIP file to a folder you can write to, for example `C:\MUNA_MASAKA`.
2. Open that folder in File Explorer.
3. Click the address bar, type `cmd`, and press Enter.
4. Create and activate a virtual environment:

```bat
python -m venv venv
venv\Scripts\activate
```

5. Install dependencies:

```bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

6. Set a private secret key for this local run. Replace the sample with a long, random value that you do not share:

```bat
set MUNA_MASAKA_SECRET_KEY=replace-this-with-a-long-random-secret-value
```

7. Create the first administrator account:

```bat
flask --app app create-admin
```

The command asks for a username, full name and password. Use a unique password of at least 12 characters. The password is not echoed while typing.

8. Start the website:

```bat
python app.py
```

9. Open these addresses in your browser:

- Customer website: http://127.0.0.1:5000/
- Staff login: http://127.0.0.1:5000/admin/login
- Management dashboard: http://127.0.0.1:5000/admin/dashboard
- Health check: http://127.0.0.1:5000/health

To stop the local server, return to Command Prompt and press `Ctrl+C`.

## Management roles

- **admin:** all management functions, including staff account creation and suspension.
- **manager:** products, orders, customer records, suppliers, batch records, reports and support.
- **staff:** order and customer-care operations. Staff cannot reconcile payment status or administer staff accounts.

Create manager/staff accounts after signing in as administrator through **Staff access**. Give each staff member their own account; do not share logins.

## How transactions work in this release

1. Customer adds items to the shopping trolley.
2. Customer signs in or registers.
3. Customer enters contact and fulfilment details and chooses a payment method.
4. The application checks stock, records the order, creates a unique transaction reference and marks payment **Pending**.
5. The management team verifies receipt through the official merchant channel and updates the payment record. Only authorised managers/administrators can change payment status.
6. Order progress can be updated and viewed by the customer.

**Important payment limitation:** MTN Mobile Money and Airtel Money are not yet connected to a live payment gateway in this project. The application does not send a real payment prompt, debit a wallet or verify a provider callback. A Pending transaction reference is an order/reconciliation reference only, not proof that money has been paid. Never ask customers for their Mobile Money PIN or password.

To activate live payments, the business must obtain merchant approval and API credentials from its chosen payment provider or an authorised payment aggregator. The integration then needs signed callback verification, duplicate-callback protection, transaction reconciliation, refund handling and end-to-end testing. Do not place merchant secrets in source code or send them through chat.

## Data storage and backup

The SQLite database is created automatically at `database/store.db` the first time the app starts. It contains customer accounts, product records, orders, order lines, transaction references, suppliers, batches and support tickets.

- Stop the app before copying the database for a simple backup.
- Keep backups in a private location with restricted access.
- Do not include the live database or real customer data in public ZIP files or source control.
- For multiple staff working concurrently or larger commercial traffic, migrate to a managed PostgreSQL/MySQL database and test the migration before launch.

## Production deployment checklist

This ZIP is a locally runnable project and is **not a one-click public production deployment**. Before accepting real customers or money:

1. Deploy behind HTTPS using a production WSGI server and a maintained hosting environment.
2. Set a strong, unique `MUNA_MASAKA_SECRET_KEY` through the hosting provider's secret manager.
3. Set `MUNA_COOKIE_SECURE=1` when HTTPS is active.
4. Configure production database backups, monitoring, error logging and restore tests.
5. Add rate limiting / account lockout and operational monitoring to login and payment-related routes.
6. Complete independent security testing, privacy review and Ugandan data protection compliance review.
7. Publish verified delivery zones, delivery fees, opening hours, perishable-product returns/refunds and customer support procedures.
8. Replace illustrative product catalogue entries and externally hosted stock photos with the business's verified prices, units, stock, product descriptions and genuine product photographs.
9. Connect and test the approved MTN/Airtel payment gateway and provider callbacks before enabling live payment collection.
10. Test all customer and staff journeys on real mobile devices and common browsers.

## Tests

A starter automated test suite is provided in `tests/test_app.py`. Install dependencies and run:

```bat
python -m unittest discover -s tests -v
```

The project authoring environment used for this package did not have Flask installed and could not reach the package index, so a live Flask server/test-client run was not possible during packaging. Python syntax and Jinja template compilation were checked separately. Run the test suite on the installation computer before commercial use.

## Brand and imagery

The catalogue currently uses illustrative externally hosted stock-photo URLs, not AI-generated images. They are examples and are not representations of MUNA MASAKA's actual inventory or farm. Replace them with real product photographs and verify the image licensing/hosting terms before public launch.

## Project structure

```text
MUNA_MASAKA_PREMIUM_GROCERY/
  app.py
  requirements.txt
  README.md
  .env.example
  .gitignore
  static/
    css/style.css
    js/main.js
  templates/
  tests/
  database/        (created automatically at runtime)
```
