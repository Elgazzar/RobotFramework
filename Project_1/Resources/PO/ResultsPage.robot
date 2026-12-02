*** Settings ***
Documentation     Page Object 2: Results Page locators and verifications.
Library           SeleniumLibrary


*** Variables ***
${RESULTS_HEADING}        xpath=//h2[text()='Results']
${RESULT_TEXT}            id=result


*** Keywords ***
Verify Page Loaded
    Wait Until Page Contains Element    ${RESULTS_HEADING}

Verify Result Contains
    [Arguments]    ${expected_text}
    Element Should Contain    ${RESULT_TEXT}    ${expected_text}
