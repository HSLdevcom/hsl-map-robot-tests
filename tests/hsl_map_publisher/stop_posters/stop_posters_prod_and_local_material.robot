*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    1010107
${MATERIAL_TYPE}    stop_posters

*** Test Cases ***
Compare Prod and Local Material
    [Tags]    local    prod-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Prod
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Default    environment=prod
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

    Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=local