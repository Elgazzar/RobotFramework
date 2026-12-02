*** Settings ***
Documentation     Example Test Suite demonstrating the layered Robot Framework structure.
Resource          ../Resources/AppKeywords.robot

Test Setup        Begin Web Test
Test Teardown     End Web Test


*** Test Cases ***
User Can Search From Home Page
    [Documentation]    Verifies that searching on the home page displays the results page.
    [Tags]    smoke    example
    Go To Home Page
    Search For Item    Robot Framework
    Verify Search Results    Robot Framework
