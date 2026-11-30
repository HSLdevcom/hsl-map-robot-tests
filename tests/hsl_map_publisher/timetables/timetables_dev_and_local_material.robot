*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    1010107
${MATERIAL_TYPE}    timetables

*** Test Cases ***
Compare Dev and Local Material
    [Tags]    local    dev-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
    
Generate Local Material
    [Tags]    local
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

Generate Dev Material
    [Tags]    dev
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
    Logout From HSL Map Publisher

Just Compare Files
    [Tags]    local    dev-local
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local