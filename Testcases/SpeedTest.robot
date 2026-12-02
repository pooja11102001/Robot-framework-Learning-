*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demowebshop.tricentis.com/register

*** Test Cases ***
RegTest

    open browser    ${url}      ${browser}
    maximize browser window
    ${implicit_time}=   get selenium implicit wait
    log to console      ${implicit_time}
    set selenium timeout    10 seconds
#    ${time} =        get selenium timeout
#    log to console    ${time}
#    set selenium timeout    10 seconds
#    ${speed} =        get selenium speed
#    log to console    ${speed}
#    set selenium speed    2 seconds
    select radio button    Gender      M
    input text    id:FirstName 2     David
    input text    id:LastName       Den
    input text    id:Email          Test@gmail.com
    input text    id:Password       123422
    input text    id:ConfirmPassword    123422


#    ${speed} =        get selenium speed
#    log to console    ${speed}
#    ${time} =        get selenium timeout
#    log to console    ${time}
   ${implicit_time}=   get selenium implicit wait
    log to console      ${implicit_time}
    close browser