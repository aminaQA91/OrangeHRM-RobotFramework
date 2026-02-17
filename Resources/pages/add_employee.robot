*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BUTTON_ADD}                            xpath=//button[normalize-space()='Add']
${FIRST_NAME_INPUT}                      xpath=//input[@name='firstName']
${MIDDLE_NAME_INPUT}                     xpath=//input[@name='middleName']
${LAST_NAME_INPUT}                       xpath=//input[@name='lastName']
${BUTTON_SAVE}=                          xpath=//button[@type='submit' and contains(.,'Save')]
${NEXT_PAGE}=                            Personal Details
