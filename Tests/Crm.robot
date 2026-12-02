*** Settings ***
Documentation       This is some basic info about the whole suite
Library             SeleniumLibrary


*** Variables ***


*** Test Cases ***
Should be able to add new customers
    [Documentation]     This is a basic info about the TEST
    [Tags]              1006  Smoke   contacts
    log                 Starting the test case!
    #initialize Selenium
    Open Browser        https://automationplayground.com/crm/        chrome
    sleep               3s
    close browser

*** Keywords ***