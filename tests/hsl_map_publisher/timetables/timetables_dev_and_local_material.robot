*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${stop_ids}    ['1010107','1010108','1010109','1010110']
${MATERIAL_TYPE}    timetables

*** Test Cases ***
Compare Dev and Local Material
    [Tags]    local    dev-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    TRY
        Create List    ${MATERIAL_TYPE}
        Generate Material    type=${MATERIAL_TYPE}    stop_ids=${stop_ids}    template=Testiautomaatio
        Download Material    type=${MATERIAL_TYPE}    environment=dev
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

    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
    
Generate Local Material
    [Tags]    local
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Local
    TRY
        Create List    ${MATERIAL_TYPE}
        Generate Material    type=${MATERIAL_TYPE}    stop_ids=${stop_ids}    template=Testiautomaatio
        Download Material    type=${MATERIAL_TYPE}    environment=local
    FINALLY
        Delete List    ${MATERIAL_TYPE}
    END
    Logout From HSL Map Publisher

Generate Dev Material
    [Tags]    dev
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    TRY
        Create List    ${MATERIAL_TYPE}
        Generate Material    type=${MATERIAL_TYPE}    stop_ids=${stop_ids}    template=Testiautomaatio
        Download Material    type=${MATERIAL_TYPE}    environment=dev
    FINALLY
        Delete List    ${MATERIAL_TYPE}
    END
    Logout From HSL Map Publisher

Just Compare Files
    [Tags]    local    dev-local
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local