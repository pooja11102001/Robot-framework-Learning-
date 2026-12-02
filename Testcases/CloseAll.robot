*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Test for closing multiple browsers

    open browser     https://testautomationpractice.blogspot.com/   chrome
    maximize browser window
    open browser     https://demoqa.com/automation-practice-form    chrome
    maximize browser window

    close all browsers