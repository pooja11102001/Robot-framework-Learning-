
*** Settings ***
Library    OperatingSystem

*** Test Cases ***
Verify Application HTML File Exists
    File Should Exist    ${CURDIR}${/}..${/}Application${/}index.html

Verify Application HTML File Is Not Empty
    ${content}=    Get File    ${CURDIR}${/}..${/}Application${/}index.html
    Should Not Be Empty    ${content}

Verify Robot Framework Smoke Test
    Should Be Equal    ${1 + 1}    ${2}
