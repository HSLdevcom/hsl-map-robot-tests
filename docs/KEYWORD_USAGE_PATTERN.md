# Keyword Usage Pattern Study

## Overview
This document outlines the pattern for using the keyword suite for generating and comparing materials, based on the "Compare Dev and Local Material" test case as the reference implementation.

## Keywords Overview

### 1. Create List And Generate Material

```robot
[Arguments]    ${type}=stop_posters    ${location}=1010107    ${template}=Default    ${environment}=prod
[Documentation]    Creates list, generates material, and downloads PDF for specified material type
```

**What it does:**
1. Creates a list in the HSL Map Publisher UI for the given environment
2. Generates material (PDF) based on material type, location, and template
3. Downloads the material
4. Saves it to: `results/${environment}.pdf`

**Parameters:**
- `${type}` - Material type (e.g., "stop_posters", "timetables")
- `${location}` - Location code (e.g., "1010107")
- `${template}` - Template to use (e.g., "Default", "Testiautomaatio")
- `${environment}` - Environment (prod/dev/local) - controls login and file naming

**Teardown:** Automatically deletes the list via teardown

### 2. Compare Material

```robot
[Arguments]    ${type}    ${env1}    ${env2}    ${include_metadata}=${False}
[Documentation]    Compare two PDF documents across all dimensions: text, structure, images, fonts, and signatures.
```

**What it does:**
1. Compares two PDF files across multiple dimensions:
   - Text content
   - Document structure
   - Images
   - Fonts
   - Signatures
   - Optionally: metadata

**Parameters:**
- `${type}` - Material type (used to locate files from config)
- `${env1}` - First environment name (e.g., "prod", "dev")
- `${env2}` - Second environment name (e.g., "local", "dev")
- `${include_metadata}` - Optional: compare metadata (default: False)

**File Locations:** Looks for `results/${env1}.pdf` and `results/${env2}.pdf`

---

## Reference Implementation: "Compare Dev and Local Material"

### Test Structure Pattern

```robot
*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    1010107
${MATERIAL_TYPE}    stop_posters

*** Test Cases ***
Compare Dev and Local Material
    [Tags]    local    dev-local    comparison
    [Teardown]    Logout On Teardown
    
    # Step 1: Generate material from FIRST environment
    Login To HSL Map Publisher Dev
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
    Logout From HSL Map Publisher
    
    # Step 2: Generate material from SECOND environment
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

    # Step 3: Compare the generated files (all checks in one keyword)
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
```

### Key Pattern Points

1. **Login/Generate/Logout Cycle**
   ```robot
   Login To HSL Map Publisher <ENVIRONMENT>
   Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<TEMPLATE>    environment=<ENVIRONMENT>
   Logout From HSL Map Publisher
   ```

2. **File Path**
   - Format: `results/<environment>.pdf`
   - Example: `results/dev.pdf`, `results/local.pdf`, `results/prod.pdf`

3. **Comparison Pattern**
   ```robot
   Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
   ```
   - Automatically runs: text, structure, images, fonts, signatures
   - Optional: add `include_metadata=True` to also compare metadata

---

## Existing Test Cases Using This Pattern

### stop_posters folder

#### ✅ stop_posters_prod_and_dev_material.robot
- Compares: Prod (Default template) vs Dev (Testiautomaatio template)
- Uses: `Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=dev`
- Files: `results/prod.pdf` vs `results/dev.pdf`

#### ✅ stop_posters_prod_and_local_material.robot
- Compares: Prod (Default template) vs Local (Testiautomaatio template)
- Uses: `Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=local`
- Files: `results/prod.pdf` vs `results/local.pdf`

#### ✅ stop_posters_dev_and_local_material.robot (REFERENCE CASE)
- **Compare test:** Dev vs Local (same Testiautomaatio template)
- **Generate tests:** Individual generate for Dev and Local
- **Just Compare:** Compares with metadata enabled
- Files: `results/dev.pdf` vs `results/local.pdf`

### timetables folder

#### ✅ timetables_prod_and_dev_material.robot
- Compares: Prod (Default template) vs Dev (Testiautomaatio template)
- Uses: `Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=dev`
- Files: `results/prod.pdf` vs `results/dev.pdf`

#### ✅ timetables_prod_and_local_material.robot
- Compares: Prod (Default template) vs Local (Testiautomaatio template)
- Uses: `Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=local`
- Files: `results/prod.pdf` vs `results/local.pdf`

#### ✅ timetables_dev_and_local_material.robot
- **Compare test:** Dev vs Local (same Testiautomaatio template)
- **Generate tests:** Individual generate for Dev and Local
- **Just Compare:** Compares with metadata enabled
- Files: `results/dev.pdf` vs `results/local.pdf`

---

## Standard Test Case Templates

### Template 1: Comparison Between Two Environments

```robot
*** Test Cases ***
Compare <Env1> and <Env2> Material
    [Tags]    <env_tag>    <env1>-<env2>    comparison
    [Teardown]    Logout On Teardown
    
    Login To HSL Map Publisher <Env1>
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<Template1>    environment=<env1_lower>
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher <Env2>
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<Template2>    environment=<env2_lower>
    Logout From HSL Map Publisher

    Compare Material    type=${MATERIAL_TYPE}    env1=<env1_lower>    env2=<env2_lower>
```

### Template 2: Generate Single Material

```robot
*** Test Cases ***
Generate <Env> Material
    [Tags]    <env_tag>
    [Teardown]    Logout On Teardown
    
    Login To HSL Map Publisher <Env>
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<Template>    environment=<env_lower>
    Logout From HSL Map Publisher
```

### Template 3: Compare Existing Files

```robot
*** Test Cases ***
Just Compare Files
    [Tags]    <env_tags>
    
    Compare Material    type=${MATERIAL_TYPE}    env1=<env1_lower>    env2=<env2_lower>    include_metadata=True
```

---

## Best Practices

1. **Material Type Variable**
   ```robot
   *** Variables ***
   ${MATERIAL_TYPE}    stop_posters
   ```
   - Use actual material type name
   - Consistent across all tests in the file

2. **Environment Naming in Calls**
   - Use lowercase: `environment=prod`, `environment=dev`, `environment=local`
   - Matches file naming convention

3. **Template Selection**
   - Prod environments typically use: `template=Default`
   - Dev/Local environments typically use: `template=Testiautomaatio`
   - Follow the same template for all tests in a comparison file

4. **File Path Consistency**
   - Files automatically saved as: `results/{environment}.pdf`
   - `Compare Material` automatically finds them

5. **Login/Logout Pattern**
   - Login → Generate → Logout cycle for each environment
   - Use `[Teardown] Logout On Teardown` for cleanup
   - Keyword handles its own list deletion via teardown

6. **Tagging Strategy**
   - Use tags like: `local`, `dev-local`, `prod-dev`, `comparison`
   - Helps with filtering and reporting

---

## Summary Checklist for New Tests

- [ ] Material type variable set (e.g., `${MATERIAL_TYPE}    stop_posters`)
- [ ] Location variable defined (e.g., `${location}    1010107`)
- [ ] Login → Generate → Logout cycle for each environment
- [ ] `Create List And Generate Material` called with: `type`, `location`, `template`, `environment`
- [ ] `Compare Material` called with: `type`, `env1`, `env2`
- [ ] Files automatically saved to: `results/{environment}.pdf`
- [ ] Teardown set to: `Logout On Teardown`
- [ ] Proper tags assigned (local, comparison, environment pairs, etc.)
