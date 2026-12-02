*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
LoginTC
    open browser    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login    edge
    maximize browser window
    wait until element is visible    name:username    timeout=20s

    input text    name:username    Admin
    input text    name:password    admin123

    capture element screenshot    //img[@alt='company-branding']   login1_form.png
    capture page screenshot    loginTc1.png