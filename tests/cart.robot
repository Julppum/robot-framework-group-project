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

Add Backpack To Cart
    Click    id=add-to-cart-sauce-labs-backpack

*** Test Cases ***

TC-04 Product Sorting
    Login To Swag Labs

    Select Options By    css=.product_sort_container    value    hilo

    ${firstPrice}=    Get Text    xpath=(//div[@class="inventory_item_price"])[1]

    Log    First price after sorting: ${firstPrice}    

TC-05 Add Product To Cart
    Login To Swag Labs

    Add Backpack To Cart

    Get Text    css=.shopping_cart_badge    ==    1

TC-06 Remove Product From Cart
    Login To Swag Labs

    Add Backpack To Cart

    Click    css=.shopping_cart_link

    Click    id=remove-sauce-labs-backpack

    Get Element Count    css=.shopping_cart_badge    ==    0

