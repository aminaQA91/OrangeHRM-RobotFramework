*** Settings ***
Library        SeleniumLibrary
Resource       ../variables/config.robot

*** Variables ***
${LOGIN_LABEL}         Login
*** Keywords ***

Open App
    open browser    ${URL}   ${BROWSER}
    maximize browser window
    wait until page contains    ${LOGIN_LABEL}
End App
    close all browsers