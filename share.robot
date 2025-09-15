*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${URL1}         http://11.11.11.119:30810/
${URL2}         http://11.11.11.119:30812/
${BROWSER}      Chrome

*** Keywords ***

robot 
*** Test Cases ***
Check Sharing Vehicle
    Open Browser  ${URL1}  ${BROWSER}
    ##Wait Until Element Is Visible       xpath=//*[@id="__next"]/form/div/div[1]
    ##Wait Until Element Is Visible       xpath=//*[@id="__next"]/form/div/div[2]
    Maximize Browser Window
    Input Text      id=username        0812345677
    Input Text      id=password        P@ssw0rd#001
    ##Click Element       xpath=/html/body/div[2]/div/div[2]/div/form/div[1]/div[2]/div[2]/div/div/button
    Click Element       xpath=//button[text()='เข้าสู่ระบบ']
    Sleep       2s
    ##Wait data when login
    Input text          xpath=//*[@id="«r2»"]     ธรา
    Sleep       1s
    Click Element       xpath=/html/body/div[2]/div[2]/div[2]/div/div[2]/div/div/div[2]/div/div[1]/div[2]/div[2]/div
    Sleep       1s
    Click Element       xpath=/html/body/div[2]/div[2]/div[2]/div/div[2]/div/div[2]/div/div[1]/div[4]/div[8]/div/div/img[2]
    Sleep       1s
    ##Click Element       xpath=/html/body/div[3]/div[3]/div/div[3]/div[4]/div/div[1]/div[2]/div[1]/div/span/input
    ##Click Element       xpath=//*[@id="«r6f»"]
    ##Click Element       xpath=/html/body/div[4]/div[3]/div/div[2]/div[1]/div[2]/div[25]/div
    ##Click Element       xpath=/html/body/div[4]/div[3]/div/div[2]/div[1]/div[2]/div[26]/div
    ##Click Element       xpath=/html/body/div[3]/div[3]/div/div[5]/div[2]/button[2]
    ##Click Element       xpath=
    Capture Page Screenshot     TC_share_001.png
    Sleep       10s