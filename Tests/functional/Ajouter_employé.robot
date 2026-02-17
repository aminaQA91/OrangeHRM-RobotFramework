*** Settings ***
Library    SeleniumLibrary

Resource       ../../Resources/Keywords/login_keywords.robot
Resource       ../../Resources/keywords/dashboard_keywords.robot
Resource      ../../Resources/hooks/Setup_teardown.robot
Resource      ../../Resources/Keywords/logout_keywords.robot
Resource      ../../Resources/Keywords/add_employee.robot
Resource      ../../Resources/Keywords/add_personal_details.robot
*** Test Cases ***
Ajouter Un Nouveau Employe
      [Documentation]    ce test vérifier l'ajout d'un employé
      [Tags]             test fonctionnel
     Setup_teardown.Open App
     login_keywords.Login With Valid Credentials
     dashboard_keywords.Verifier l'acces au Manu PIM
     add_employee.Ajouter Un Employé
     add_personal_details.Ajouter Les Détails Personnel D'un Employé