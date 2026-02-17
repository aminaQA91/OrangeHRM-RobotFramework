*** Settings ***
Library    SeleniumLibrary
Resource    ../pages/dashboard_page.robot

*** Keywords ***
Verifier l'acces au Manu PIM
# Test commit Amina

    CLICK LINK                   ${PIM_MENU}
    wait until page contains       ${PIM_HEADER}