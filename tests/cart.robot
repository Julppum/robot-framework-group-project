*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}         https://www.saucedemo.com
${USERNAME}    standard_user
${PASSWORD}    secret_sauce

*** Keywords ***

Login To Swag Labs
    Open Browser    ${URL}    chrome
    Maximize Browser Window

    Input Text    id:user-name    ${USERNAME}
    Input Text    id:password     ${PASSWORD}

    Click Button    id:login-button

    Wait Until Element Is Visible
    ...    css:.product_sort_container
    ...    10s

Add Backpack To Cart
    Click Button    id:add-to-cart-sauce-labs-backpack

*** Test Cases ***
TC-04 Product Sorting
    Login To Swag Labs

    Select From List By Value    css:.product_sort_container    hilo

    ${firstPrice}=    Get Text    xpath=(//div[@class="inventory_item_price"])[1]

    Should Be Equal    ${firstPrice}    $49.99

    Close Browser

TC-05 Add Product To Cart
    Login To Swag Labs

    Add Backpack To Cart

    Element Text Should Be
    ...    css:.shopping_cart_badge
    ...    1

    Close Browser

TC-06 Remove Product From Cart
    Login To Swag Labs

    Add Backpack To Cart

    Click Element    css:.shopping_cart_link

    Wait Until Element Is Visible
    ...    id:remove-sauce-labs-backpack
    ...    10s

    Click Button    id:remove-sauce-labs-backpack

    Wait Until Page Does Not Contain Element
    ...    css:.shopping_cart_badge
    ...    10s

    Close Browser