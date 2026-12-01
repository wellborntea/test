*** Settings ***
Library    Browser
Resource    keywords.resource
Suite Setup    Initialize Environment    dataset=Ahoj
Suite Teardown    Close Browser    ALL
Test Teardown    Run Keyword If Test Failed    Take Screenshot    fullPage=True

*** Variables ***
${BASE_URL}    https://www.google.com

*** Test Cases ***
Open and Verify Title
    [Tags]    test
    New Context    viewport={"width": 1920, "height": 1080}    recordVideo={"dir": "test", 'showActions': {'position': 'bottom', 'style': {'title': 'font-size: 32px'}}}
    New Page    ${BASE_URL}
    ${title}    Get Title    *=    Google
    Log To Console    Page title: ${title}
    ${parent}=    Get Page Ids    CURRENT
    Log To Console    Parent Page ID: ${parent}
    New Page    https://seznam.cz
    ${title}    Get Title    *=    Seznam
    Log To Console    Page title: ${title}
    Fill Text    css=div > label > input[name=q]    Počasí
    Click    css=[data-dot='search-button']
    Wait For Load State
    Log To Console    Searched for weather!
    Switch Page        ${parent}[0]
    Fill Text    css=textarea[name=q]    Počasí
    Click    css=div[class='dRYYxd'] > button[role='link']
    Wait For Load State

    Close Context
