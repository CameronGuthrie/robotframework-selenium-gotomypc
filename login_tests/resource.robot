*** Settings ***
Documentation     A resource file with reusable keywords and variables
...
...
...
...
Library          SeleniumLibrary

*** Variables ***
${SERVER}             saucedemo.com
${BROWSER}            Edge
${DELAY}              0
${VALID USER}         standard_user
${VALID PASSWORD}     secret_sauce
${LOGIN URL}          https://www.${SERVER}/
${INVENTORY URL}      https://www.${SERVER}/inventory.html

*** Keywords ***
Open Browser to Login page
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed     ${DELAY}
    Login Page Should Be Open

Login Page Should Be Open
    Title Should Be     Swag Labs
    Page Should Contain    Accepted usernames are:

Go To Login Page
    Go To     ${LOGIN URL}
    Login Page Should Be Open

Input Username
    [Arguments]     ${user-name}
    Input Text    user-name     ${user-name}
    
Input Password
    [Arguments]     ${password}
    Input Text    password     ${password}

Submit Credentials
    Click Button    login-button

Inventory Page Should Be Open
    Location Should Be     ${INVENTORY URL}
    Page Should Contain    Products

Click Logout Button
    Click Button    react-burger-menu-btn
    Wait UntilElement is Visible     logout_sidebar_link
    Click Link    logout_sidebar_link