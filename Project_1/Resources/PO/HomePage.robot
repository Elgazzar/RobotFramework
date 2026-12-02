*** Settings ***
Documentation     Page Object 1: Home Page locators and low-level interactions.
Library           SeleniumLibrary


*** Variables ***
${HOME_URL}               data:text/html,<html><head><title>Demo Home</title></head><body><h1>Welcome</h1><input id="search-input" type="text" /><button id="search-btn" onclick="document.body.innerHTML='<h2>Results</h2><p id=result>Results for: ' + document.getElementById('search-input').value + '</p>'">Search</button></body></html>
${HOME_HEADING}           xpath=//h1[text()='Welcome']
${SEARCH_INPUT}           id=search-input
${SEARCH_BUTTON}          id=search-btn


*** Keywords ***
Load
    Go To    ${HOME_URL}

Verify Page Loaded
    Wait Until Page Contains Element    ${HOME_HEADING}

Enter Search Term
    [Arguments]    ${term}
    Input Text    ${SEARCH_INPUT}    ${term}

Submit Search
    Click Button    ${SEARCH_BUTTON}
