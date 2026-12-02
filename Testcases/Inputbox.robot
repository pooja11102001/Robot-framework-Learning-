*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}  https://www.saucedemo.com/

*** Test Cases ***
TestcaseofInputbox
    open browser    ${url}      ${browser}
    maximize browser window
    title should be    Swag Labs
    ${username_txt}     set variable    id:user-name
    element should be visible    ${username_txt}
    element should be enabled    ${username_txt}
    input text    ${username_txt}   poojitha.popuri@gmail.com
    sleep    5
    clear element text    ${username_txt}
    sleep   3

    close browser

*** Keywords ***
