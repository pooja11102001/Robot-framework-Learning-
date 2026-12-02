*** Settings ***

Library    SeleniumLibrary

*** Test Cases ***
Handling alerts
    #opening the browser
    open browser    https://testautomationpractice.blogspot.com/    chrome
    maximize browser window
    click element    xpath://*[@id="confirmBtn"]

    sleep       3
   # handle alert    accept
   #handle alert      dismiss
   #handle alert     leave

   alert should be present    Press a button!
