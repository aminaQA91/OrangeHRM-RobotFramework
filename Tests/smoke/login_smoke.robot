*** Settings ***
Library    SeleniumLibrary
Resource    ../../Resources/hooks/Setup_teardown.robot
Resource    ../../Resources/Keywords/login_keywords.robot
Test Setup        Open App
#Test Teardown     End App
# robot C:\Users\Utilisateur\PycharmProjects\OrangeHRM\Tests\smoke\login_smoke.robot
*** Test Cases ***
Valid user can login and see dashboard
     [Documentation]  Test authentification
     [Tags]           smoke test1
     login_keywords.Login With Valid Credentials