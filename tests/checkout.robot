*** Settings ***
Library    SeleniumLibrary
Test Teardown    Close Browser

*** Variables ***
${URL}               https://www.saucedemo.com
${VALID_USER}        standard_user
${VALID_PASSWORD}    secret_sauce

&{VALID_CHECKOUT}
...    firstName=Valid
...    lastName=Tester
...    postalCode=12345

&{INVALID_CHECKOUT}
...    firstName=
...    lastName=Tester
...    postalCode=12345

*** Keywords ***

Login
    Open Browser    ${URL}    Chrome
    Maximize Browser Window

    Input Text    id:user-name    ${VALID_USER}
    Input Text    id:password     ${VALID_PASSWORD}

    Click Button    id:login-button

    Wait Until Element Is Visible
    ...    css=.inventory_list
    ...    timeout=10s

Add Backpack To Cart
    Click Button    id:add-to-cart-sauce-labs-backpack

Open Cart
    Click Element    css=.shopping_cart_link

    Wait Until Element Is Visible
    ...    id:checkout
    ...    timeout=10s

Start Checkout
    Click Button    id:checkout

    Wait Until Element Is Visible
    ...    id:first-name
    ...    timeout=10s

Fill Checkout Information
    [Arguments]    ${firstName}    ${lastName}    ${postalCode}

    Input Text    id:first-name    ${firstName}
    Input Text    id:last-name     ${lastName}
    Input Text    id:postal-code   ${postalCode}

Continue Checkout
    Click Button    id:continue

Finish Checkout Process
    Wait Until Element Is Visible
    ...    id:finish
    ...    timeout=10s

    Click Button    id:finish

Logout
    Click Element    id:react-burger-menu-btn

    Wait Until Element Is Visible
    ...    id:logout_sidebar_link
    ...    timeout=10s

    Click Element    id:logout_sidebar_link

    Wait Until Element Is Visible
    ...    id:user-name
    ...    timeout=10s

*** Test Cases ***

TC-07 Successful Checkout
    Login

    Add Backpack To Cart

    Open Cart

    Start Checkout

    Fill Checkout Information
    ...    ${VALID_CHECKOUT}[firstName]
    ...    ${VALID_CHECKOUT}[lastName]
    ...    ${VALID_CHECKOUT}[postalCode]

    Continue Checkout

    Finish Checkout Process

    Page Should Contain
    ...    Thank you for your order!

TC-08 Unsuccessful Checkout
    Login

    Add Backpack To Cart

    Open Cart

    Start Checkout

    Fill Checkout Information
    ...    ${INVALID_CHECKOUT}[firstName]
    ...    ${INVALID_CHECKOUT}[lastName]
    ...    ${INVALID_CHECKOUT}[postalCode]

    Continue Checkout

    Wait Until Element Is Visible
    ...    css=[data-test="error"]
    ...    timeout=10s

    Element Should Contain
    ...    css=[data-test="error"]
    ...    Error: First Name is required

TC-10 Successful Logout
    Login

    Logout

    Page Should Contain Element
    ...    id:user-name

    Page Should Contain Element
    ...    id:login-button
