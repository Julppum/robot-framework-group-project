*** Settings ***
Library    Browser

*** Variables ***
${URL}         https://www.saucedemo.com
${USERNAME}    standard_user
${PASSWORD}    secret_sauce

*** Keywords ***
Login To Swag Labs
    New Browser    chromium
    New Page    ${URL}

    Fill Text    id=user-name    ${USERNAME}
    Fill Text    id=password     ${PASSWORD}

    Click    id=login-button

*** Test Cases ***
TC-05 Add Product To Cart
    Login To Swag Labs

    Click    id=add-to-cart-sauce-labs-backpack

    Get Text    css=.shopping_cart_badge    ==    1
    