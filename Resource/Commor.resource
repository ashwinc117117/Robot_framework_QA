*** settings ***
Library    SeleniumLibrary
Variables   ../Resource/${env}_Test_Data_File.py
Variables   ../Locators/Search_Box_Home.py

*** Keywords ***
Login_chrome_browser
    Open Browser    ${URL}      ${Browser}
    Maximize Browser Window

Search_On_Amazon
    Wait Until Page Contains Element    id=twotabsearchtextbox  timeout=10
    Input Text      ${Search_Box_Id}    ${Text_Search_Value}
    Click Element       ${Search_Box_Button_Click}
    Wait Until Page Contains Element   //h1[@aria-label="Shop books"]   timeout=10

Set_Timeout
    [Arguments]     ${time}=5
    Sleep   ${time}
    Return From Keyword     sleep ${time}

