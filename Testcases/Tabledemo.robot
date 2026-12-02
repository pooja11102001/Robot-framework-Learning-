*** Settings ***
Library    SeleniumLibrary
*** Test Cases ***
TableValidations
        open browser    https://testautomationpractice.blogspot.com/    chrome
        maximize browser window
        ${rows}=        get element count    xpath://table[@name='BookTable']/tbody/tr
        ${columns}=     get element count    xpath://table[@name='BookTable']/tbody/tr[1]/th

        log to console    ${rows}
        log to console    ${columns}

        table column should contain    //table[@name='BookTable']   2   Author
        table row should contain       //table[@name='BookTable']   3   Learn Java
        table cell should contain      //table[@name='BookTable']   5  2   Mukesh
        table header should contain    //table[@name='BookTable']   Subject

        close browser
