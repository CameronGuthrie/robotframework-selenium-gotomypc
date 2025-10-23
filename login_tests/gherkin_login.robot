*** Settings ***
Documentation     A test suite with a single Gherkin stlye test.
...               
...               This will be a different syntax of the
...               login_success.robot file
Resource          resource.robot
Test Teardown     Close Browser

*** Test Cases ***
Valid Login
    Given Browser is opened to login page
    When User "standard_user" logs in with password "secret_sauce"
    Then Inventory Page Should Be Open

*** Keywords ***
Browser is opened to login page
    Open browser to login page

User "${user-name}" logs in with password "${password}"
    Input username    ${user-name}
    Input password    ${password}
    Submit credentials