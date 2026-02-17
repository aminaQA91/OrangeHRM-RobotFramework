*** Settings ***
Library    SeleniumLibrary
Resource    ../pages/logout_page.robot


*** Keywords ***
Logout
     [Documentation]    logout de l'application
     [Tags]             smoke test3
     #wait until page contains      ${USER_DROPDOWN}      20s
    # click element                ${USER_DROPDOWN}      20s
     click link                   ${OPTION_LOGOUT}
     wait until page contains     ${PAGE_LOGIN}