*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
HandlingTaggedWindows
    open browser    https://demo.automationtesting.in/Windows.html  chrome
    maximize browser window

    click element   xpath://a[@href='http://www.selenium.dev']//button[@class='btn btn-info'][normalize-space()='click']
    maximize browser window
    sleep       2

    switch window    title=Selenium
    click element    xpath://span[normalize-space()='Projects']

    sleep       3
    close all browsers