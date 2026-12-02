*** Settings ***
Library    SeleniumLibrary
*** Test Cases ***
GetAlllinksTest
        open browser     https://www.countries-ofthe-world.com/     chrome
        maximize browser window
        ${Alllinkscount}=   get element count    xpath://a
        log to console    ${Alllinkscount}


        FOR    ${i}     IN RANGE    1   ${Alllinkscount+1}
        ${linktext}=    get text    xpath:(//a)[${i}]
        log to console    ${linktext}
        END
