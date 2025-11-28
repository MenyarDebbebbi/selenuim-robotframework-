*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    https://demo.nopcommerce.com/

*** Test Cases ***
Test Parametre
    Open Browser    ${url}    chrome
    Maximize Browser Window
    Title Should Be    nopCommerce demo store. Home page title
    Click Element    xpath://a[@class='ico-login']
    Wait Until Element Is Visible    id:Email    10s
    ${email_txt}=    Set Variable    id:Email
    Element Should Be Visible    ${email_txt}
    Element Should Be Enabled    ${email_txt}
    Input Text    ${email_txt}    dhouib.walid@gmail.com
    Sleep    5
    Clear Element Text    ${email_txt}
    Sleep    5
    Close Browser

*** Keywords ***