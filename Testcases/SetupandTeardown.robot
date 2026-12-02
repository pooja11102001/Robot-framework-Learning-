*** Settings ***
Suite Setup     log to console      Opening Browaser
Suite Teardown  log to console     Closing Browser
Test Setup      log to console     Login to application
Test Teardown    log to console     Logout from application

*** Test Cases ***
TC1 Prepaid Recharge
        log to console    This is prepaid recharge
TC2 Postpaid recharge
        log to console      This is postpaid recharge
TC3 Search
        log to console    This is search test case
TC4 Advanced search
        log to console    This is advanced search test case