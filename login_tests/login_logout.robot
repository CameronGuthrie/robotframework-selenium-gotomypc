*** Settings ***
Documentation     A test suite with a single test for a successful login
...
...
...
...
Resource          resource.robot

*** Test Cases ***
Valid Login
    Open Browser to Login page
    Input Username     standard_user
    Input Password     secret_sauce
    Submit Credentials
    Inventory Page Should Be Open

Valid Logout
    Click Logout Button   
    Login Page Should Be Open
    [Teardown]     Close Browser