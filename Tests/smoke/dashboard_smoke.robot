*** Settings ***
Library        SeleniumLibrary
Resource       ../../Resources/Keywords/login_keywords.robot
Resource       ../../Resources/keywords/dashboard_keywords.robot
Resource      ../../Resources/hooks/Setup_teardown.robot
Resource      ../../Resources/Keywords/logout_keywords.robot

# robot C:\Users\Utilisateur\PycharmProjects\OrangeHRM\Tests\smoke\dashboard_smoke.robot

*** Test Cases ***
Vérifier L'accès Au Dashboard
     [Documentation]    ce test vérifier l'accès au dashboard
     Setup_teardown.Open App
     login_keywords.Login With Valid Credentials
     dashboard_keywords.Verifier l'acces au Manu PIM
     #add_employee.Ajouter Un Employé
     #logout_keywords.Logout

