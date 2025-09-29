*** Settings ***
Library    SeleniumLibrary
Resource    ../Resources/Setup.robot
Resource    ../Page Objects/Login.robot


*** Keywords ***
Opening a Chrome Incognito window

    ${options}=                          Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method                          ${options}    add_argument    --incognito
    Create Webdriver                     ${Browser}    options=${options}
    Go To                                ${DsyncUI_URL}
    Maximize Browser Window
    Delete All Cookies
    Wait Until Element Is Visible        ${Email_TextField}        ${TimeOut}