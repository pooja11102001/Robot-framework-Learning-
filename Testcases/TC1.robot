*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${browser}  chrome
${url}  https://www.saucedemo.com/

*** Test Cases ***
LoginTest
    Open Browser   ${url}    ${browser}
    loginToApplication
    [Teardown]    Close Browser

*** Keywords ***
loginToApplication
    Open Browser    https://www.saucedemo.com/    chrome
    Maximize Browser Window
    Wait Until Element Is Visible    id=user-name    10s
    Input Text        id=user-name    standard_user
    Input Password    id=password     secret_sauce
    Click Button      id=login-button
    Wait Until Page Contains Element    css=.inventory_list    10s
    [Teardown]    Close Browser