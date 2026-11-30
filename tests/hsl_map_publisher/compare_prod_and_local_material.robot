*** Settings ***
Library    Browser
Library    DocTest.PdfTest
Resource    ../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    1010107

*** Test Cases ***
Compare Prod and Local Material
    [Tags]    local    prod-local    comparison
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Prod
    Create List And Generate Material    location=${location}    type=Reference    template=Default
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher Local
    Create List And Generate Material    location=${location}    type=Candidate    template=Testiautomaatio
    Logout From HSL Map Publisher

    ${file1}=    Set Variable    results/${location}-Reference.pdf
    ${file2}=    Set Variable    results/${location}-Candidate.pdf
    Compare Pdf Documents With All Checks    ${file1}    ${file2}
