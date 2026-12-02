*** Settings ***
Library          SeleniumLibrary
Resource         ../Resources/login_resources.robot
Suite Setup      Open my browser
Suite Teardown   Closer browsers
Test Template    Invalid Login

*** Test Cases ***
Valid user empty pass     tomsmith     ${Empty}
Valid user wrong pass     tomsmith     abc
Wrong user valid pass     wronguser    SuperSecretPassword!
Wrong user empty pass     wronguser    ${Empty}
Wrong user wrong pass     wronguser    xyz

*** Keywords ***
Invalid Login
    [Arguments]    ${username}    ${password}
    Open login page
    Input username    ${username}
    Input pwd         ${password}
    Click login button
    Error message should be visible

