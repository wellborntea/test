*** Settings ***
Library    Browser
Resource    keywords.resource

*** Test Cases ***
Search something
    New Browser    firefox
    New Page    https://www.seznam.cz
    Fill Text    css=div > label > input[name=q]    Počasí
    Click    css=[data-dot='search-button']
    Wait For Load State
    Log To Console    Searched for weather!
    Close Browser

Login User with Password
    Connect to server
    Login User    abc    123
    Get User ID    def
    [Teardown]    Close server connection