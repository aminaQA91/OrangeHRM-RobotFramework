*** Settings ***
Library    SeleniumLibrary
Resource    ../variables/config.robot
Resource    ../variables/testdata.robot



*** Variables ***

${USERNAME_INPUT}      xpath=//input[@placeholder='Username']
${PASSWORD_INPUT}      xpath=//input[@placeholder='Password']
${LOGIN_BUTTON}        xpath=//button[normalize-space()='Login']
${DASHBOARD_LABEL}     Dashboard
*** Keywords ***





