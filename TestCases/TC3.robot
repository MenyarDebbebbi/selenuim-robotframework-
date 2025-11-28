*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    http://www.practiceselenium.com/practice-form.html

*** Test Cases ***
Pratices Form
    Open Browser    ${url}    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    tag:input    15s
    ${all_radios}=    Get WebElements    xpath://input[@type='radio']
    Log    Found ${all_radios.__len__()} total radio buttons
    ${radio_sex}=    Get WebElements    xpath://input[@type='radio' and (@name='sex' or @id='sex')]
    Run Keyword If    ${radio_sex.__len__()} > 0    Click Element    ${radio_sex[0]}    ELSE    Log    No sex radio button found, trying alternative
    Run Keyword If    ${radio_sex.__len__()} == 0    Click Element    xpath://input[@type='radio'][1]
    ${radio_exp}=    Get WebElements    xpath://input[@type='radio' and @name='exp' and @value='5']
    Run Keyword If    ${radio_exp.__len__()} > 0    Click Element    ${radio_exp[0]}    ELSE    Click Element    xpath://input[@type='radio' and contains(@value,'5')]
    Select Checkbox    Black Tea
    Select Checkbox    Red Tea
    Select From List By Label    continent    australia
    Select From List By Index    continents    6
    Select From List By Label    selenium_commands    Switch Commands
    Select From List By Label    selenium_commands    WebElement Commands
    Close Browser
