# robot-framework-group-project
# Swag Labs Test Automation Project (Robot Framework)

## Course

Fundamentals of Functional Testing

## Group Members

| Member | Responsibility |
|----------|-------------|
| Julia Kalliokorpi | Login & Test Data |
| Emma Botha-Sola | Products & Cart |
| Marika Siltakoski | Checkout & Logout |

---

# Project Description

This project implements automated functional tests for the Swag Labs web application using Robot Framework.

The objective is to convert selected test cases from the approved Test Plan into automated Robot Framework test cases and execute them successfully.

Application under test:

https://www.saucedemo.com

---

# Test Strategy

## Testing Objectives

The objectives of this project are:

- Verify key user workflows.
- Automate selected test cases from the Test Plan.
- Implement reusable Robot Framework keywords.
- Use variables and test data.
- Execute automated positive and negative test scenarios.
- Produce maintainable and repeatable automated regression tests.

---

## Scope

Included functionalities:

- Login
- Product Browsing
- Product Sorting
- Shopping Cart
- Checkout
- Logout

Out of scope:

- Security testing
- Performance testing
- Backend testing
- Database testing

---

# Project Structure

```text
robot-project/
│
├── tests/
│   ├── login.robot
│   ├── cart.robot
│   │── checkout.robot
│   │── productpage.robot
│   │── search.robot
│
├── resources/
│   └── common_keywords.robot
│
├── variables/
│   └── testdata.robot
│
├── results/
│    └── .gitkeep
│
├── README.md
│
├── .gitignore
└── requirements.txt
```

---

# Automated Test Cases

| ID | Test Case | Type |
|------|----------|----------|
| TC-01 | Successful Login | Positive |
| TC-02 | Invalid Login | Negative |
| TC-04 | Product Sorting | Positive |
| TC-05 | Add Product To Cart | Positive |
| TC-06 | Remove Product From Cart | Positive |
| TC-07 | Successful Checkout | Positive |
| TC-08 | Unsuccessful Checkout | Negative |
| TC-10 | Successful Logout | Positive |

---

# Work Distribution

## Julia – Login & Test Data

### Files

```text
tests/login.robot
variables/testdata.robot
```

### Test Cases

- TC-01 Successful Login
- TC-02 Invalid Login

### Responsibilities

- Create Login test automation
- Create login-related reusable keywords
- Maintain test data variables
- Implement login assertions
- Verify execution results

---

## Emma – Products & Cart

### Files

```text
tests/cart.robot
```

### Test Cases

- TC-04 Product Sorting
- TC-05 Add Product To Cart
- TC-06 Remove Product From Cart

### Responsibilities

- Cart automation
- Product sorting automation
- Cart assertions
- Cart reusable keywords
- Verify execution results

---

## Marika – Checkout & Documentation

### Files

```text
tests/checkout.robot
README.md
.gitignore
```

### Test Cases

- TC-07 Successful Checkout
- TC-08 Unsuccessful Checkout
- TC-10 Successful Logout

### Responsibilities

- Checkout automation
- Checkout validation
- Logout automation
- Documentation

---

# Reusable Keywords

Reusable keywords are stored in:

```text
resources/common_keywords.robot
```

Examples:

- Open Swag Labs
- Login
- Add Product To Cart
- Open Cart
- Checkout
- Logout

Purpose:

- Reduce code duplication
- Improve maintainability
- Improve readability

---

# Test Data

Variables are stored in:

```text
variables/testdata.robot
```

Example test data:

```robot
*** Variables ***

${URL}    **          https://www.saucedemo.com

${VALID_USER}         standard_**er
${VALID_PASSWORD}     secret_s**ce

${INVALID_USER}       invalid**ser
${INVALID_PASSWORD}   secret_sauce
```

---

# Tools Used

- Robot Framework
- SeleniumLibrary
- Chrome Browser
- GitHub
- Visual Studio Code
- Copilot was used to aid us through installation of testing tools, error handling and making sure the tests are done right

---

# Installation

## Install Python

Verify installation:

```bash
python --version
```

---

## Install Robot Framework

```bash
pip install robotframework
```

---

## Install SeleniumLibrary

```bash
pip install robotframework-seleniumlibrary
```

---

## Install Browser Driver (Optional)

Google Chrome must be installed on your system.

Most modern Selenium versions automatically manage the required browser driver.

If you encounter driver-related issues, you can install a driver manager manually:

```bash
pip install webdriver-manager
```
---

# Execute Tests

Run all tests:

```bash
robot tests/
```

Save results into results folder:

```bash
robot -d results tests/
```

Run a specific test suite and save result into the results folder:

```bash
robot -d results tests/<file-name>.robot
```

Example:
```bash
robot -d results tests/login.robot
```

---

# Test Results

## Login Tests

| Test Case | Status |
|------------|---------|
| TC-01 Successful Login | Passed |
| TC-02 Invalid Login | Passed |

Execution Summary:
2 tests, 2 passed, 0 failed

---

## Cart Tests

| Test Case | Status |
|------------|---------|
| TC-04 Product Sorting | Passed |
| TC-05 Add Product To Cart | Passed |
| TC-06 Remove Product From Cart | Passed |

Execution Summary:
3 tests, 3 passed, 0 failed
---

## Checkout Tests

| Test Case | Status |
|------------|---------|
| TC-07 Successful Checkout | Passed |
| TC-08 Unsuccessful Checkout | Passed |
| TC-10 Logout | Passed |

Execution Summary:
3 tests, 3 passed, 0 failed
---

# GitHub Collaboration

Each participant worked using their own feature branch.

Branches:

```text
julia-feature-login-robot
mergen-jalkeen-saa-poistaa
feature-cart-robot
feature-cart-robot-selenium
marika-test-branch
```

Workflow:

1. Create feature branch
2. Implement assigned functionality
3. Commit changes regularly
4. Push branch to GitHub
5. Create Pull Request
6. Merge after review

---

# Lessons Learned

- Robot Framework supports clear and maintainable test automation.
- Reusable keywords simplify automation scripts.
- Separating test data improves maintainability.
- GitHub branches and Pull Requests support teamwork effectively.
- Environment setup should be verified before implementing tests.

---

# Expected Outcome

The project demonstrates successful automation of selected Swag Labs functional test cases using Robot Framework while applying reusable keywords, variables, assertions and collaborative version control practices.


# Test Execution Results
First Test Run
The Robot Framework test suite was executed after merging all team members' contributions into the main branch.
Results
Metric	Result
Total Tests	8
Passed	3
Failed	5
Success Rate	37.5%

## Passed Test Cases

- TC-01 Successful Login
- TC-02 Invalid Login
- TC-05 Add Product To Cart
Failed Test Cases

- TC-04 Product Sorting
- TC-06 Remove Product From Cart
- TC-07 Successful Checkout
- TC-08 Unsuccessful Checkout
- TC-10 Successful Logout
## Analysis
The first execution identified several issues related to element locators, page navigation, and synchronization between Selenium and the application's user interface. Based on these findings, the affected test cases were reviewed and corrected before the second execution round.


## Second Test Run
After implementing fixes and improvements, the Robot Framework test suite was executed again using the latest version of the main branch.
Results
Metric	Result
Total Tests	8
Passed	7
Failed	1
Success Rate	87.5%

## Passed Test Cases

- TC-01 Successful Login
- TC-02 Invalid Login
- TC-04 Product Sorting
- TC-05 Add Product To Cart
- TC-07 Successful Checkout
- TC-08 Unsuccessful Checkout
- TC-10 Successful Logout
Remaining Failed Test

- TC-06 Remove Product From Cart
Error
StaleElementReferenceException
## Technical Analysis
The test fails after removing an item from the shopping cart. During execution, Selenium attempts to access an element reference that is no longer valid because the page DOM has been updated following the removal action.
This type of failure is commonly associated with synchronization issues between the test script and dynamic page updates. The application updates the cart contents successfully, but the test attempts to interact with a previously located element after its underlying DOM reference has changed.


# Overall Evaluation
The second test execution demonstrated significant improvement compared to the initial test run. The number of successful test cases increased from 3 to 7 out of 8 tests. Login, sorting, checkout, and logout functionalities were successfully validated. The only remaining issue is related to the cart item removal scenario and appears to be caused by a Selenium synchronization issue after a dynamic page update.
