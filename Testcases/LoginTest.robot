*** Settings ***
Library         SeleniumLibrary
Resource         ../Resources/LoginKeywords.robot
Test Teardown    Close Browser

*** Variables ***
${URL}           https://parabank.parasoft.com/parabank/index.htm?ConnType=JDBC
${BROWSER}       chrome
${VALID_USER}    john
${VALID_PASS}    demo

*** Test Cases ***
Valid Login
    Open My Browser    ${URL}    ${BROWSER}
    Enter Username    ${VALID_USER}
    Enter Password    ${VALID_PASS}
    Click SignIn
    Verify Successful Login

Invalid Login
    Open My Browser    ${URL}    ${BROWSER}
    Enter Username    ${VALID_USER}
    Enter Password    wrongpass
    Click SignIn
    Verify Login Failed