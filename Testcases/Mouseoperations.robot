*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
MouseActions
        #Right click/open context menu
        open browser    https://swisnl.github.io/jQuery-contextMenu/demo.html   edge
        maximize browser window

        open context menu    xpath://span[@class='context-menu-one btn btn-neutral']

        sleep   2

        #Double click

        go to   https://testautomationpractice.blogspot.com/
        maximize browser window
        double click element    xpath://button[normalize-space()='Copy Text']

        sleep   2

        #Drag and Drop

        Open Browser    https://www.globalsqa.com/demo-site/draganddrop/    edge
        Maximize Browser Window
        Sleep    2

    # Switch into the iframe first
    Select Frame    xpath://div[@class='single_tab_div resp-tab-content resp-tab-content-active']//iframe[@class='demo-frame']

    # Now drag a photo (inside the frame) to the trash (inside the frame)
    Wait Until Element Is Visible    css:#gallery li:first-child    10s
    Drag And Drop    css:#gallery li:first-child    id:trash
    Sleep    2

    # Return to the main page when done

    Close Browser