*** Settings ***
Documentation     App Keyword File: combines Page Objects into high-level business workflows.
Library           SeleniumLibrary
Resource          PO/HomePage.robot
Resource          PO/ResultsPage.robot


*** Variables ***
${BROWSER}        headlesschrome


*** Keywords ***
Begin Web Test
    Open Browser    about:blank    ${BROWSER}
    Set Window Size    1280    800

End Web Test
    Close All Browsers

Go To Home Page
    HomePage.Load
    HomePage.Verify Page Loaded

Search For Item
    [Arguments]    ${search_term}
    HomePage.Enter Search Term    ${search_term}
    HomePage.Submit Search

Verify Search Results
    [Arguments]    ${expected_term}
    ResultsPage.Verify Page Loaded
    ResultsPage.Verify Result Contains    ${expected_term}
