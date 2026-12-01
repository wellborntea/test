*** Settings ***
Documentation    Resource file
Library    CustomLibrary.py

*** Keywords ***
Initialize Environment
    [Arguments]    ${dataset} 
    New Browser    firefox
    Log To Console    Using setup: ${dataset}

Connect to server
    Connect    https://test    2230

Close server connection
    Disconnect

Login User
    [Arguments]    ${login}    ${password}
    Set Login Name    ${login}
    Set Password    ${password}
    Authenticate

Get User ID
    [Arguments]    ${id}
    Get User ID    ${id}