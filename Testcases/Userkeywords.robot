*** Settings ***
Library    SeleniumLibrary
Resource    ../Resources/resources.robot
*** Variables ***
${url}       https://www.saucedemo.com
${browser}   chrome


*** Test Cases ***
TC1
        ${pageTitle} =       launchBrowser   ${url}  ${browser}
        log     ${pageTitle}
        log to console    ${pageTitle}
        input text    name=user-name    Poojitha
        input text    name=password     password

#*** Keywords ***
#launchBrowser
#        [Arguments]     ${appurl}   ${appbrowser}
#        open browser    ${appurl}   ${appbrowser}
#        maximize browser window
#        ${title}=   get title
#        [Return]     ${title}