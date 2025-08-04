*** Settings ***
Library    SeleniumLibrary

*** Variables ***


${USERNAME}    home
${PASSWORD}    login

${LOCATOR_USERNAME}    txt1
${LOCATOR_PWDLOGIN}    txt2
${LOCATOR_BTNLOGIN}    btnLogin


${Browser}           chrome
${locator_iframe}    id=RightFrame


${URL1}              http://test//web1
${URL2}              http://test//web2



*** Keywords ***
Input Data Login
    [Arguments]    ${url}
    
    Run Keyword If    '${url}' == '${URL1}'    Set Test Variable    ${LOCATOR_USERNAME}    txtUser
    Run Keyword If    '${url}' == '${URL1}'    Set Test Variable    ${LOCATOR_PWDLOGIN}    txtPassCode
    Run Keyword If    '${url}' == '${URL2}'    Set Test Variable    ${LOCATOR_USERNAME}    txt1
    Run Keyword If    '${url}' == '${URL2}'    Set Test Variable    ${LOCATOR_PWDLOGIN}    txt2
       
    Sleep  2s
    Input Text    ${LOCATOR_USERNAME}    ${USERNAME}
    Wait Until Element Is Visible    ${LOCATOR_PWDLOGIN}    10s
    Input Text    ${LOCATOR_PWDLOGIN}    ${PASSWORD}
    Sleep  5s
    Execute Javascript    document.getElementById("${LOCATOR_BTNLOGIN}").classList.remove("hidden")
    Wait Until Element Is Visible    ${LOCATOR_BTNLOGIN}    20s
    Scroll Element Into View    ${LOCATOR_BTNLOGIN}
    Click Element    ${LOCATOR_BTNLOGIN}


Open WebBrowser
    [Arguments]    ${url}
    Open Browser    ${url}    ${Browser}
    Maximize Browser Window

Select Main Frame
     Wait Until Element Is Visible    ${locator_iframe}    30s
     Select Frame    ${locator_iframe}

