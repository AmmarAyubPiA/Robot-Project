*** Settings ***
Library    SeleniumLibrary
Resource    ../Resources/Setup.robot
Resource    ../Page Objects/Login.robot


*** Keywords ***
Logging into the Dsync UI successfully
    Input Text                       ${Email_TextField}                   ${Username}
    Input Text                       ${Password_TextField}                ${Password}
    Click Element                    ${SignIn_Button}
    Wait Until Element Is Visible    ${Dashboard_NavigationButton}        ${TimeOut}