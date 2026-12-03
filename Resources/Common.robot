# Created by MElgazzar at 12/3/2026
*** Settings ***
Library             SeleniumLibrary
*** Variables ***

*** Keywords ***
Begin Web Test
    Open Browser        about:blank       chrome
End Web Test
    close browser