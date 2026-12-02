*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Handling Frames
    Open Browser    https://the-internet.herokuapp.com/nested_frames    chrome
    Maximize Browser Window

    Select Frame    name=frame-top
    Select Frame    name=frame-left
    Execute Javascript    document.body.style.backgroundColor='yellow'
    Element Text Should Be    tag=body    LEFT
    Sleep    2s
    Unselect Frame

    Select Frame    name=frame-top
    Select Frame    name=frame-middle
    Execute Javascript    document.body.style.backgroundColor='lightgreen'
    Element Text Should Be    tag=body    MIDDLE
    Sleep    2s
    Unselect Frame

    Select Frame    name=frame-bottom
    Execute Javascript    document.body.style.backgroundColor='orange'
    Element Text Should Be    tag=body    BOTTOM
    Sleep    2s
    Unselect Frame

    [Teardown]    Close Browser