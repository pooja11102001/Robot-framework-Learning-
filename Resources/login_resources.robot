*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${Login URL}    https://the-internet.herokuapp.com/login
${Browser}      chrome

*** Keywords ***
Open my browser
    Open Browser    ${Login URL}    ${Browser}
    Maximize Browser Window

Closer browsers
    Close All Browsers

Open login page
    Go To    ${Login URL}

Input username
    [Arguments]    ${username}
    Wait Until Element Is Visible    id:username    10s
    Input Text    id:username    ${username}

Input pwd
    [Arguments]    ${password}
    Input Text    id:password    ${password}

Click login button
    Click Button    css:button[type='submit']

Click logout button
    Click Link    Logout

Error message should be visible
    Wait Until Element Is Visible    id:flash    5s
    Element Should Contain    id:flash    is invalid

Dashboard page should be visible
    Page Should Contain    Secure Area