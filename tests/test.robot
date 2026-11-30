*** Settings ***
Library    Browser

*** Test Cases ***
Open and Verify Title
    New Browser    chromium
    New Context    viewport={"width": 1920, "height": 1080}
    New Page    https://www.seznam.cz
    ${title}    Get Title    *=    Seznam
    Log To Console    Page title: ${title}
    Close Browser