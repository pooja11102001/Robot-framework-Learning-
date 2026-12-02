*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Handling Navigation Tests
    open browser    https://www.google.com/      edge
    maximize browser window
    ${loc} =    get location
    log to console    ${loc}
    sleep   3

    go to           https://www.bing.com/
    ${loc} =    get location
    log to console    ${loc}
    sleep   3


    go back
    ${loc} =    get location
    log to console    ${loc}