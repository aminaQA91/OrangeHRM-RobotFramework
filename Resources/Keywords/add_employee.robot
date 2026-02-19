*** Settings ***
Library       SeleniumLibrary
Library       Collections
Resource      ../pages/add_employee.robot
Resource      ../variables/prenoms_femme.robot
Resource      ../variables/prenoms_homme.robot
Resource      ../variables/noms.robot
Resource      ../variables/middleName.robot

*** Keywords ***
Ajouter Un Employé
# test commit by amina
    Wait Until Element Is Visible    ${BUTTON_ADD}    60s
    Click Button    ${BUTTON_ADD}

    Wait Until Element Is Visible    ${FIRST_NAME_INPUT}    20s
    ${all_prenoms}     combine lists     ${PRENOMS_HOMME}    ${PRENOMS_FEMME}
    ${firstName}=     Evaluate    random.choice(${all_prenoms})        random
     Input Text        ${FIRST_NAME_INPUT}    ${firstName}

    ${middleName}=    evaluate    random.choice($MIDDLE_NAME)     random
    input text        ${MIDDLE_NAME_INPUT}       ${middleName}

     ${lastName}=      Evaluate    random.choice($NOMS)           random
     Input Text        ${LAST_NAME_INPUT}    ${lastName}


    Scroll Element Into View    ${BUTTON_SAVE}
    Click Button    ${BUTTON_SAVE}

     wait until page contains      ${NEXT_PAGE}       60s