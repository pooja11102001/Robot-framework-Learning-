*** Settings ***
Library          SeleniumLibrary
#Library          DataDriver    file=../Testdata/LoginData.xlsx    sheet_name=Sheet1
Library          DataDriver    file=../Testdata/LoginData.csv
Resource         ../Resources/login_resources.robot
Suite Setup      Open my browser
Suite Teardown   Closer browsers
Test Template    Invalid Login



*** Test Cases ***
#Login Test With Excel    ${username}    ${password}

Login Test With Csv    ${username}    ${password}

*** Keywords ***
Invalid Login
    [Arguments]    ${username}    ${password}
    Open login page
    Input username    ${username}
    Input pwd         ${password}
    Click login button
    Error message should be visible