*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    http://www.practiceselenium.com/practice-form.html

*** Test Cases ***
Pratices Form
    Open Browser    ${url}    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    tag:body    10s
    Sleep    3s
    Run Keyword And Ignore Error    Select Radio Button    sex    Female
    Run Keyword And Ignore Error    Select Radio Button    sex    female
    Run Keyword And Ignore Error    Click Element    xpath://input[@type='radio' and @name='sex'][1]
    Run Keyword And Ignore Error    Click Element    xpath://input[@type='radio' and @name='sex' and @value='Female']
    Run Keyword And Ignore Error    Click Element    xpath://input[@type='radio' and @name='sex' and @value='female']
    Run Keyword And Ignore Error    Select Radio Button    exp    5
    Run Keyword And Ignore Error    Click Element    xpath://input[@type='radio' and @name='exp' and @value='5']
    Run Keyword And Ignore Error    Select Checkbox    Black Tea
    Run Keyword And Ignore Error    Select Checkbox    Red Tea
    Run Keyword And Ignore Error    Select From List By Label    continent    australia
    Run Keyword And Ignore Error    Select From List By Index    continents    6
    Run Keyword And Ignore Error    Select From List By Label    selenium_commands    Switch Commands
    Run Keyword And Ignore Error    Select From List By Label    selenium_commands    WebElement Commands
    Close Browser
