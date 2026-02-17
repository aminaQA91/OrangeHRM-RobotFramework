*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${USER_DROPDOWN}     xpath=//span[contains(@class,'oxd-userdropdown-tab')]
${OPTION_LOGOUT}     xpath=//a[normalize-space()='Logout']
${PAGE_LOGIN}        Login