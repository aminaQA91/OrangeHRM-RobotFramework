*** Settings ***
Library    SeleniumLibrary
Resource    ../pages/add_personal_details.robot
Resource    ../pages/add_employee.robot
Resource    ../variables/prenoms_femme.robot


*** Keywords ***
Ajouter Les Détails Personnel D'un Employé
     [Arguments]     ${DRIVER'S_LICENCE_NEMBER_VALUE}=test       ${LICENSE_EXPIRY_VALUE}= 2026-12-02     ${DATE_OF_BIRTH_VALUE}=1991-09-19

      scroll element into view                   ${DRIVER'S_LICENCE_NUMBER_INPUT}
      input text                                 ${DRIVER'S_LICENCE_NUMBER_INPUT}       ${DRIVER'S_LICENCE_NEMBER_VALUE}
      click element                           ${LICENSE_EXPIRY_DATE_INPUT}
      clear element text                      ${LICENSE_EXPIRY_DATE_INPUT}
      #Press Keys       ${LICENSE_EXPIRY_DATE_INPUT}    ${LICENSE_EXPIRY_VALUE}
      click Element      ${LICENSE_EXPIRY_DATE_INPUT}
      clear element text    ${LICENSE_EXPIRY_DATE_INPUT}
      input text         ${LICENSE_EXPIRY_DATE_INPUT}      ${LICENSE_EXPIRY_VALUE}
      element attribute value should be        ${LICENSE_EXPIRY_DATE_INPUT}     value     ${LICENSE_EXPIRY_VALUE}
      click element      ${NATIONALITY_INPUT}
      wait until element is visible     ${MOroccan_NATIONALITY}
      click element     ${MOroccan_NATIONALITY}
      click element      ${MARITAL_STATUS_INPUT}
      wait until element is visible    ${MARITAL_STATUS_VALUE}
      click element                    ${MARITAL_STATUS_VALUE}
      Wait Until Page Does Not Contain Element    xpath=//div[contains(@class,'oxd-form-loader')]    20s
      Click Element    ${MARITAL_STATUS_INPUT}
      Scroll Element Into View    xpath=//div[@role="listbox"]//span[normalize-space(.)="Single"]
      Wait Until Element Is Visible               ${MARITAL_STATUS_VALUE}    20s
      Click Element                               ${MARITAL_STATUS_VALUE}
      clear element text                          ${DATE_OF_BIRTH_INPUT}
      input text                                  ${DATE_OF_BIRTH_INPUT}     ${DATE_OF_BIRTH_VALUE}
      Element Attribute Value Should Be           ${DATE_OF_BIRTH_INPUT}    value    ${DATE_OF_BIRTH_VALUE}
      IF  '${FIRST_NAME_INPUT}'    IN    @{PRENOMS_FEMME}
      click element         ${CHECKBOX_FEMALE}
      ELSE
      click element        ${CHECKBOX_MALE}
      END



