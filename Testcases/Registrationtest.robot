*** Settings ***
Resource         ../Resources/LoginKeywords.robot
Resource         ../Resources/Registrationkeywords.robot
Test Teardown    Close Browser

*** Variables ***
${URL}         https://parabank.parasoft.com/parabank/index.htm?ConnType=JDBC
${BROWSER}     chrome
${PASSWORD}    Test@1234

*** Test Cases ***
Register With Valid Data
    Open My Browser    ${URL}    ${BROWSER}
    Click Register Link
    ${user}=    Generate Unique Username
    Enter Personal Details    Test    User    1 Main Street    Hyderabad    Telangana    500001    9999999999    123-45-6789
    Enter Registration Credentials    ${user}    ${PASSWORD}    ${PASSWORD}
    Click Register Button
    Verify Registration Success    ${user}
    Click Logout

Register With Mismatched Passwords
    Open My Browser    ${URL}    ${BROWSER}
    Click Register Link
    ${user}=    Generate Unique Username
    Enter Personal Details    Test    User    1 Main Street    Hyderabad    Telangana    500001    9999999999    123-45-6789
    Enter Registration Credentials    ${user}    ${PASSWORD}    Different@1
    Click Register Button
    Verify Registration Error    ${exp_pwdMismatch}

Register With Existing Username
    Open My Browser    ${URL}    ${BROWSER}
    Click Register Link
    Enter Personal Details    Test    User    1 Main Street    Hyderabad    Telangana    500001    9999999999    123-45-6789
    Enter Registration Credentials    john    ${PASSWORD}    ${PASSWORD}
    Click Register Button
    Verify Registration Error    ${exp_userExists}