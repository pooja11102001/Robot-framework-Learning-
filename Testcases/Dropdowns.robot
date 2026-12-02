*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://testautomationpractice.blogspot.com/

*** Test Cases ***
Handling dropdown and lists

    open browser    ${url}  ${browser}
    maximize browser window

    select from list by label    id:country     United Kingdom
    sleep     5
    select from list by index    id:country     5
    sleep    5
    select from list by value    id:country     canada
    sleep    5

    #list box

    select from list by label    id:colors      Blue
    sleep    2
    select from list by value    id:colors      green
    sleep    2
    unselect from list by label    id:colors    Blue

    close browser