*** Settings ***
Documentation       This is some basic info about the whole suite
Library             SeleniumLibrary
#Run the script:
#robot -d results Tests/crm.robot

*** Variables ***


*** Test Cases ***
Should be able to add new customers
    [Documentation]     This is a basic info about the TEST
    [Tags]              1006  Smoke   contacts
    log                 Starting the test case!
    #initialize Selenium
    Open Browser        https://automationplayground.com/crm/        chrome
    Page Should Contain    Customers Are Priority
    Click Link    id=SignIn
    Page Should Contain    Login
    Input Text    id=email-id           admin@robotframeworktutorial.com
    Input Text    id=password           qwe
    Click Button    id=submit-id
    Page Should Contain    Our Happy Customers
    sleep               3s
    close browser

*** Keywords ***