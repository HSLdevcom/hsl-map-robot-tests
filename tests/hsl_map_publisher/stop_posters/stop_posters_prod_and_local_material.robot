*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${stop_ids}    ['1010107']
${MATERIAL_TYPE}    stop_posters

*** Test Cases ***
Compare Prod and Local Material
    [Tags]    local    prod-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Prod
    TRY
        Create List    ${MATERIAL_TYPE}
        Generate Material    type=${MATERIAL_TYPE}    stop_ids=${stop_ids}    template=Default
        Download Material    type=${MATERIAL_TYPE}    environment=prod
    FINALLY
        Delete List    ${MATERIAL_TYPE}
    END
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher Local
    TRY
        Create List    ${MATERIAL_TYPE}
        Generate Material    type=${MATERIAL_TYPE}    stop_ids=${stop_ids}    template=Testiautomaatio
        Download Material    type=${MATERIAL_TYPE}    environment=local
    FINALLY
        Delete List    ${MATERIAL_TYPE}
    END
    Logout From HSL Map Publisher

    Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=local