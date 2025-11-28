*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://demo.nopcommerce.com/
${FIRSTNAME}   menyar
${LASTNAME}   debbebi
${EMAIL}  menyardebbebi14@gmail.com
${PASSWORD}    12345678

*** Test Cases ***
Register New Account
    Open Browser    ${URL}    chrome
    Click Element    xpath://a[@class='ico-register']
    Wait Until Element Is Visible    id:FirstName    10s
    Input Text    id:FirstName    ${FIRSTNAME}
    Input Text    id:LastName    ${LASTNAME}
    Input Text    id:Email    ${EMAIL}
    Input Text    id:Password    ${PASSWORD}
    Input Text    id:ConfirmPassword    ${PASSWORD}
    Click Element    id:register-button
    Close Browser
