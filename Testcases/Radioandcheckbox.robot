*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demoqa.com/automation-practice-form

*** Test Cases ***
Testing Radio buttons and check boxes

    open browser    ${url}  ${browser}
    maximize browser window
    set selenium speed    2seconds

    #selecting Radio buttons
    select radio button    gender   Female

    #selecting check boxes
    select checkbox    id:hobbies-checkbox-2
    select checkbox    id:hobbies-checkbox-3

    unselect checkbox    id:hobbies-checkbox-2

    close browser