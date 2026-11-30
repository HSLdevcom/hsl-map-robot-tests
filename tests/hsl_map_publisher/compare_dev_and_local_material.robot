*** Settings ***
Library    Browser
Library    DocTest.PdfTest
Resource    ../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    1010107

*** Test Cases ***
Compare Dev and Local Material
    [Tags]    local    dev-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    Create List And Generate Material    location=${location}    type=Reference    template=Testiautomaatio
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher Local
    Create List And Generate Material    location=${location}    type=Candidate    template=Testiautomaatio
    Logout From HSL Map Publisher

    ${file1}=    Set Variable    results/${location}-Reference.pdf
    ${file2}=    Set Variable    results/${location}-Candidate.pdf
    Compare Pdf Documents With All Checks    ${file1}    ${file2}

Generate Local Material
    [Tags]    local
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Local
    Create List And Generate Material    location=${location}    type=Local
    Logout From HSL Map Publisher

Generate Dev Material
    [Tags]    local
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Dev
    Create List And Generate Material    location=${location}    type=Local
    Logout From HSL Map Publisher

Just Compare Files
    [Tags]    local    dev-local
    ${file1}=    Set Variable    results/${location}-Reference.pdf
    ${file2}=    Set Variable    results/${location}-Candidate.pdf
    Compare Pdf Documents With All Checks    ${file1}    ${file2}    include_metadata=True
