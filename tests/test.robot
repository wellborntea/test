*** Settings ***
Library    Browser

*** Test Cases ***
Open and Verify Title
    New Browser    firefox
    New Context    viewport={"width": 1920, "height": 1080}
    New Page    https://www.google.com
    ${title}    Get Title    *=    Google
    Log To Console    Page title: ${title}
    Close Browser