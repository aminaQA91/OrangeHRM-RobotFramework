*** Settings ***
Library         SeleniumLibrary
Resource        ../pages/login_page.robot




*** Keywords ***


Login With Valid Credentials
       input text                          ${USERNAME_INPUT}    ${LOGIN}
       input text                          ${PASSWORD_INPUT}    ${PASSWORD}
       click button                        ${LOGIN_BUTTON}
       wait until page contains            ${DASHBOARD_LABEL}      20s