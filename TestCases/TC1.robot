*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://demo.nopcommerce.com/
${EMAIL}   menyardebbebi14@gmail.com
${PASSWORD}    12345678

*** Test Cases ***
Login Test
    Open Browser    ${URL}    chrome
    Click Element    xpath://a[@class='ico-login']
    Wait Until Element Is Visible    id:Email    10s
    Input Text    id:Email    ${EMAIL}
    Input Text    id:Password    ${PASSWORD}
    Run Keyword And Ignore Error    Wait Until Element Is Visible    xpath://button[@class='button-1 login-button']    10s
    Capture Page Screenshot
    Click Element    xpath://button[@class='button-1 login-button']
    Close Browser