*** settings ***
Resource    ../Resource/Commor.resource
Library    String
Library     ../Resource/Test_addition_File.py

*** Test Cases ***
Verify_Amazon_Search
    [Documentation]     Doc Amazon search
    [Tags]      Amazon  Smoke
    [Timeout]   1minute
    [Setup]     Login_chrome_browser
    Search_On_Amazon
    ${Message}      Set_Timeout
    Log     ${Message}
    [Teardown]      Capture Page Screenshot

Verify_Amazon_Search1
    [Documentation]     Doc Amazon search
    [Tags]      Amazon
    [Timeout]   1minute
    [Setup]     Login_chrome_browser
    Run Keyword And Ignore Error   Search_On_Amazon
    ${Message}      Set_Timeout
    Log     ${Message}
    [Teardown]      Capture Page Screenshot

Verify_Loop_List
    [Tags]      Amazon_Loop
    FOR    ${i}    IN RANGE   0    10
        IF    ${i}== ${5}
            Log    ${i}
        END
    END
    ${a}    Set Variable    10
    log     ${a}
    Convert To Boolean    ${a}
    Should Be Equal    ${a}    10
    ${Random_Num}       Generate Random String      4
    ${Abc}      Evaluate    random.randint(0,100)      random
    ${Total_Sum}    Test_addition_File.Addition Func    ${10}      ${20}

