*** Settings ***
Library     SeleniumLibrary
Suite Setup    Configure Screenshots
Test Teardown    Close Browser

*** Variables ***
${URL}      https://www.saucedemo.com
${VALID_USER}     standard_user
${VALID_PASSWORD}     secret_sauce

&{VALID_CHECKOUT}
...    firstName=Valid
...    lastName=Tester
...    postalCode=12345

&{INVALID_CHECKOUT}
...    firstName=
...    lastName=Tester
...    postalCode=12345

*** Keywords ***

Configure Screenshots
    Set Screenshot Directory    results/screenshots

Login
    Open Browser    ${URL}  Chrome
    Maximize Browser Window
    Input Text      id:user-name    ${VALID_USER}
    Input Text      id:password     ${VALID_PASSWORD}
    Click Button    id:login-button

Add Backpack to Cart
    Click Button    id:add-to-cart-sauce-labs-backpack

Open Cart
    Click Element   id:shopping_cart_container
    Wait Until Element Is Visible    id:checkout

Start Checkout      
    Click Button    id:checkout
    Sleep    2s
    Capture Page Screenshot
    Wait Until Page Contains Element    id:first-name

Fill Checkout Information
    [Arguments]     ${firstName}     ${lastName}     ${postalCode}
    Input Text      id:first-name   ${firstName}  
    Input Text      id:last-name    ${lastName}
    Input Text      id:postal-code  ${postalCode}
    
Continue Checkout
    Click Button    id:continue
    
Finish Checkout Process
    Wait Until Element Is Visible    id:finish
    Click Button    id:finish

Logout
    Click Button    id:react-burger-menu-btn
    Wait Until Element Is Visible    css=[data-test="logout-sidebar-link"]
    Click Element    css=[data-test="logout-sidebar-link"]

*** Test Cases ***

TC-07 Successful Checkout
    Login
    Page Should Contain    Products

    Add Backpack to Cart
    Open Cart
    Page Should Contain    Your Cart

    Start Checkout
    Page Should Contain    Checkout: Your Information

    Fill Checkout Information
    ...    ${VALID_CHECKOUT}[firstName]
    ...    ${VALID_CHECKOUT}[lastName]
    ...    ${VALID_CHECKOUT}[postalCode]

    Continue Checkout
    Wait Until Page Contains Element    id:checkout_summary_container

    Page Should Contain    Checkout: Overview
    
    Finish Checkout Process


TC-08 Unsuccessful Checkout
    Login
    Page Should Contain    Products

    Add Backpack to Cart
    Open Cart
    Page Should Contain    Your Cart

    Start Checkout
    Page Should Contain    Checkout: Your Information

    Fill Checkout Information
    ...    ${INVALID_CHECKOUT}[firstName]
    ...    ${INVALID_CHECKOUT}[lastName]
    ...    ${INVALID_CHECKOUT}[postalCode]
    
    Continue Checkout
    Page Should Contain Element    css=[data-test="error"]
    

TC-10 Successful Logout
    Login
    Page Should Contain    Products

    Logout

    Location Should Be    https://www.saucedemo.com/
