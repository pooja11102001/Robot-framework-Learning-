*** Settings ***
Library      SeleniumLibrary
Library      String
Variables    ../Page Objects/Locators.py

*** Keywords ***
Click Register Link
    Click Link    ${lnk_register}

Enter Personal Details
    [Arguments]    ${first}    ${last}    ${street}    ${city}    ${state}    ${zip}    ${phone}    ${ssn}
    Input Text    ${txt_firstName}    ${first}
    Input Text    ${txt_lastName}     ${last}
    Input Text    ${txt_street}       ${street}
    Input Text    ${txt_city}         ${city}
    Input Text    ${txt_state}        ${state}
    Input Text    ${txt_zipCode}      ${zip}
    Input Text    ${txt_phone}        ${phone}
    Input Text    ${txt_ssn}          ${ssn}

Enter Registration Credentials
    [Arguments]    ${username}    ${password}    ${confirm}
    Input Text    ${txt_regUsername}    ${username}
    Input Text    ${txt_regPassword}    ${password}
    Input Text    ${txt_regConfirm}     ${confirm}

Click Register Button
    Click Button    ${btn_register}

Generate Unique Username
    ${rand}=    Generate Random String    8    [LOWER]
    RETURN    user_${rand}

Verify Registration Success
    [Arguments]    ${username}
    Element Text Should Be    ${lbl_regWelcome}    Welcome ${username}
    Element Text Should Be    ${lbl_regSuccess}    ${exp_regSuccess}

Verify Registration Error
    [Arguments]    ${expected_error}
    Element Text Should Be    ${lbl_regError}    ${expected_error}