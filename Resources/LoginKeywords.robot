*** Settings ***
Library      SeleniumLibrary
Variables    ../Page Objects/Locators.py

*** Keywords ***
Open My Browser
    [Arguments]    ${siteurl}    ${browser}
    Open Browser    ${siteurl}    ${browser}
    Maximize Browser Window

Enter Username
    [Arguments]    ${username}
    Input Text    ${txt_loginUsername}    ${username}

Enter Password
    [Arguments]    ${password}
    Input Text    ${txt_loginPassword}    ${password}

Click SignIn
    Click Button    ${btn_signin}

Verify Successful Login
    Title Should Be    ParaBank | Accounts Overview
    Element Text Should Be    ${lbl_pageTitle}    Accounts Overview

Verify Login Failed
    Element Should Contain    ${lbl_error}    could not be verified

Click Logout
    Click Link    ${lnk_logout}