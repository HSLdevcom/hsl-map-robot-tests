*** Settings ***
Library    Browser
Library    DateTime
Library    OperatingSystem
Library    DocTest.PdfTest
Variables  variables.py

*** Variables ***
${HSL_MAP_PUBLISHER_LOGIN_URL}    ${EMPTY}

*** Keywords ***
Login To HSL Map Publisher Local
    New Page    ${HSL_MAP_PUBLISHER_LOCAL_URL}
    Set Suite Variable    ${HSL_MAP_PUBLISHER_LOGIN_URL}    ${HSL_MAP_PUBLISHER_LOCAL_URL}
    Click    text=Kirjaudu (HSL ID)
    Wait For Elements State    id=input-vaadin-text-field-27    visible    timeout=30s
    Get Title    ==    HSL ID UAT
    Fill Text    id=input-vaadin-text-field-27    ${HSL_MAP_PUBLISHER_USER}
    Fill Text    id=input-vaadin-password-field-28    ${HSL_MAP_PUBLISHER_PASSWORD}
    Click    text=Sign in
    Wait For Navigation    ${HSL_MAP_PUBLISHER_LOCAL_URL}    10s
    Get Title    ==    HSL Karttajulkaisin

Login To HSL Map Publisher Dev
    New Page    ${HSL_MAP_PUBLISHER_DEV_URL}
    Set Suite Variable    ${HSL_MAP_PUBLISHER_LOGIN_URL}    ${HSL_MAP_PUBLISHER_DEV_URL}
    Click    text=Kirjaudu (HSL ID)
    Wait For Elements State    id=input-vaadin-text-field-27    visible    timeout=30s
    Get Title    ==    HSL ID UAT
    Fill Text    id=input-vaadin-text-field-27    ${HSL_MAP_PUBLISHER_USER}
    Fill Text    id=input-vaadin-password-field-28    ${HSL_MAP_PUBLISHER_PASSWORD}
    Click    text=Sign in
    Wait For Navigation    ${HSL_MAP_PUBLISHER_DEV_URL}    10s
    Get Title    ==    HSL Karttajulkaisin

Login To HSL Map Publisher Prod
    New Page    ${HSL_MAP_PUBLISHER_PROD_URL}
    Set Suite Variable    ${HSL_MAP_PUBLISHER_LOGIN_URL}    ${HSL_MAP_PUBLISHER_PROD_URL}
    Click    text=Kirjaudu (HSL ID)
    Wait For Elements State    id=gwt-uid-5    visible    timeout=30s
    Get Title    ==    Sign in to HSL Kartta (juliste- ja karttageneraattori) - HSL
    Fill Text    id=gwt-uid-5    ${HSL_MAP_PUBLISHER_USER}
    Fill Text    id=gwt-uid-9    ${HSL_MAP_PUBLISHER_PASSWORD}
    Click    text=Sign in
    Wait For Navigation    ${HSL_MAP_PUBLISHER_PROD_URL}    10s
    Get Title    ==    HSL Karttajulkaisin

Logout From HSL Map Publisher
    Wait For Elements State    text=Kirjaudu ulos    visible    timeout=10s
    TRY
        Click    text=Kirjaudu ulos
    EXCEPT
        Log    Failed to click logout button, checking if navigation occurred    WARN
    END
    Wait For Navigation    ${HSL_MAP_PUBLISHER_LOGIN_URL}    10s

Logout On Teardown
    Log    Log entry at teardown
    # Run Keyword And Ignore Error    Logout From HSL Map Publisher

Get Material Config
    [Arguments]    ${type}=stop_posters
    [Documentation]    Returns config dict for given material type
    ${config}=    Evaluate    __import__('variables').MATERIAL_CONFIG.get('${type}', {})
    RETURN    ${config}

Get Listname
    [Arguments]    ${type}=stop_posters
    [Documentation]    Generates listname with material type
    ${date}=    Get Current Date    result_format=%Y-%m-%d
    ${filename}=    Set Variable    testautomation-${type}-${date}
    RETURN    ${filename}

Create List
    [Arguments]    ${type}=stop_posters
    [Documentation]    Creates a list for specified material type
    ${list}=    Get Listname    ${type}
    TRY
        Wait For Elements State    [data-cy="create-build"]    visible    timeout=10s
        Log    Found create-build button, clicking it    INFO
        Click    [data-cy="create-build"]
        Wait For Elements State    input[name="Anna nimi tulostelistalle"]    visible    timeout=10s
        Log    Found input field, entering list name: ${list}    INFO
        Fill Text    input[name="Anna nimi tulostelistalle"]    ${list}
        Wait For Elements State    [data-cy="prompt-ok"]    visible    timeout=10s
        Log    Found OK button, clicking it    INFO
        Click    [data-cy="prompt-ok"]
    EXCEPT
        Take Screenshot
        Fail    Failed to create list for material type '${type}': ${list}
    END

Delete List
    [Arguments]    ${type}=stop_posters
    [Documentation]    Deletes the list for specified material type
    ${list}=    Get Listname    ${type}
    TRY
        Wait For Elements State    [data-cy="list"]    visible    timeout=10s
        Log    Found list button, clicking it    INFO
        Click    [data-cy="list"]
        Wait For Elements State    [data-cy="${list}-remove"]    visible    timeout=10s
        Log    Found remove button for ${list}, clicking it    INFO
        Click    [data-cy="${list}-remove"]
        Wait For Elements State    [data-cy="confirm-ok"]    visible    timeout=10s
        Log    Found confirm button, clicking it    INFO
        Click    [data-cy="confirm-ok"]
    EXCEPT
        Take Screenshot
        Fail    Failed to delete list for material type '${type}': ${list}
    END

Generate And Download Material
    [Arguments]    ${type}=stop_posters    ${location}=1010107    ${template}=Default    ${environment}=prod
    [Documentation]    Generates and downloads material PDF for specified material type
    ${list}=    Get Listname    ${type}
    ${config}=    Get Material Config    ${type}
    ${results_dir}=    Evaluate    ${config}.get('results_dir', 'results')
    ${type_selector}=    Evaluate    ${config}.get('name', 'name')
    TRY
        Log    Opening template selector for material type: ${type}    INFO
        Wait For Elements State    [data-cy="template"]    visible    timeout=10s
        Click    [data-cy="template"]

        Log    Waiting for template options to render    INFO
        Wait For Elements State    [data-cy="select-template-with-controls"]    visible    timeout=240s
        Click    [data-cy="select-template-with-controls"]

        Log    Selecting template: ${template}    INFO
        Wait For Elements State    [data-cy="${template}"]    visible    timeout=10s
        Click    [data-cy="${template}"]

        Log    Clicking instructions section    INFO
        Wait For Elements State    h4:has-text("Ohjeet")    visible    timeout=10s
        Click    h4:has-text("Ohjeet")

        Log    Clicking generate button    INFO
        Wait For Elements State    [data-cy="generate"]    visible    timeout=10s
        Click    [data-cy="generate"]

        Log    Selecting build    INFO
        Wait For Elements State    [data-cy="build-select"]    visible    timeout=10s
        Click    [data-cy="build-select"]

        Log    Selecting list: ${list}    INFO
        Wait For Elements State    [data-cy="${list}-select"]    visible    timeout=10s
        Click    [data-cy="${list}-select"]

        Log    Selecting type: ${type_selector}    INFO
        Wait For Elements State    [data-cy="${type_selector}"]    visible    timeout=10s
        Click    [data-cy="${type_selector}"]

        Log    Selecting location: ${location}    INFO
        Wait For Elements State    [data-cy="${location}"]    visible    timeout=10s
        Click    [data-cy="${location}"]

        Log    Clicking final generate button    INFO
        Wait For Elements State    [data-cy="generate-button"]    visible    timeout=10s
        Click    [data-cy="generate-button"]

        Log    Switching to list view    INFO
        Wait For Elements State    [data-cy="list"]    visible    timeout=10s
        Click    [data-cy="list"]

        Log    Waiting for material generation to complete (timeout: 5min)    INFO
        Wait For Elements State    [data-cy="${list}"] >> xpath=ancestor::div[1]/following-sibling::div >> text=/1 \/ 1 sivua generoitu|epäonnistunut/    visible    timeout=5min
        ${status_text}=    Get Text    [data-cy="${list}"] >> xpath=ancestor::div[1]/following-sibling::div >> text=/1 \/ 1 sivua generoitu|epäonnistunut/
        
        IF    'epäonnistunut' in '''${status_text}'''
            Handle Generation Failure    ${list}
            Fail    Generation failed for material type '${type}': ${status_text}
        END
    EXCEPT
        Take Screenshot
        Fail    Failed to generate material for ${type} template ${template}: ${list}
    END
    
    Log    Downloading material PDF    INFO
    ${download_promise}=    Promise To Wait For Download
    Click    [data-cy="${list}-show"] >> xpath=following-sibling::div >> button
    ${download}=    Wait For    ${download_promise}
    
    Log    Creating results directory: ${results_dir}    INFO
    Create Directory    ${results_dir}
    
    Log    Moving file to: ${results_dir}/${environment}.pdf    INFO
    Move File    ${download}[saveAs]    ${results_dir}/${environment}.pdf

Handle Generation Failure
    [Arguments]    ${list}
    Click    [data-cy="${list}-show"]
    Take Screenshot
    Click    [data-cy="build-details-close-button"]

Create List And Generate Material
    [Arguments]    ${type}=stop_posters    ${location}=1010107    ${template}=Testiautomaatio    ${environment}=prod
    [Documentation]    Creates list, generates material, and downloads PDF for specified material type
    Create List    ${type}
    Generate And Download Material    type=${type}    location=${location}    template=${template}    environment=${environment}    
    [Teardown]    Delete List    ${type}

Compare Material
    [Arguments]    ${type}    ${env1}    ${env2}    ${include_metadata}=${False}
    [Documentation]    Compare two PDF documents across all dimensions: text, structure, images, fonts, and signatures.
    ...    Set include_metadata=True to also compare metadata.
    ${config}=    Get Material Config    ${type}
    ${results_dir}=    Evaluate    ${config}.get('results_dir', 'results')
    ${file1}=    Set Variable    ${results_dir}/${env1}.pdf
    ${file2}=    Set Variable    ${results_dir}/${env2}.pdf

    Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=text
    Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=structure
    Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=images
    Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=fonts
    Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=signatures
    IF    ${include_metadata}
        Run Keyword And Continue On Failure    Compare Pdf Documents    ${file1}    ${file2}    compare=metadata
    END