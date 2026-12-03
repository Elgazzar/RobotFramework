*** Settings ***
Documentation       This is some basic info about the whole suite
Resource        ../Resources/Crm.robot
Resource        ../Resources/Common.robot
#Run the script:
#robot -d results Tests/crm.robot

*** Variables ***


*** Test Cases ***
Should be able to add new customers
    [Documentation]     This is a basic info about the TEST
    [Tags]              1006  Smoke   contacts
    log                 Starting the test case!
    Common.Begin Web Test
    Crm.Open Test Website
    Crm.Sign In Link
    Crm.Sign In Information
    Crm.Submit Button
    Crm.Verify Signin
    Common.End Web Test