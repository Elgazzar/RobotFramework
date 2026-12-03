# Created by MElgazzar at 12/3/2026
*** Settings ***
Library             SeleniumLibrary
*** Variables ***

*** Keywords ***

Open Test Website
    Go To    https://automationplayground.com/crm/
    Page Should Contain    Customers Are Priority
Sign In Link
    Click Link    id=SignIn
    Page Should Contain    Login
Sign In Information
    Input Text    id=email-id           admin@robotframeworktutorial.com
    Input Text    id=password           qwe
Submit Button
    Click Button    id=submit-id
Verify Signin
    Wait Until Page Contains   Our Happy Customers
    sleep               3s
