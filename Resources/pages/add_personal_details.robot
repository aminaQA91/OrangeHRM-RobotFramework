*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${DRIVER'S_LICENCE_NUMBER_TITLE}      Driver's License Number
${DRIVER'S_LICENCE_NUMBER_INPUT}      xpath=//input[contains(@class, 'oxd-input') and contains(@class, 'oxd-input--active')]
${LICENSE_EXPIRY_DATE_INPUT}          xpath=//div[contains(@class,'oxd-date-input')]//input
${NATIONALITY_INPUT}                  xpath=(//div[@class='oxd-select-text-input'][normalize-space()='-- Select --'])[1]
${MOroccan_NATIONALITY}               xpath=//div[@role='option' and normalize-space(.)='Moroccan']
${MARITAL_STATUS_INPUT}               xpath://label[normalize-space(.)='Marital Status']/following::div[contains(@class,'oxd-select-text-input')][1]
${MARITAL_STATUS_VALUE}               xpath=//div[contains(@class,'oxd-select-text-input') and normalize-space(.)='Single']
${DATE_OF_BIRTH_INPUT}                xpath=(//input[@placeholder='yyyy-dd-mm'])[2]
${BUTTON_SAVE_PERSONAL_DETAILS}       xpath=(//button[@type='submit'][normalize-space()='Save'])[1]
