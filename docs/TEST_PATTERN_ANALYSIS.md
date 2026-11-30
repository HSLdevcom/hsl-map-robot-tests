# Test Pattern Analysis & Reference Guide

## Pattern Study: "Compare Dev and Local Material"

This document serves as a visual guide showing how the reference test case implements the standard pattern and how other tests follow the same approach.

---

## 🔍 Reference Test: stop_posters_dev_and_local_material.robot

### Complete Example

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
    
    # Generate from Dev environment
    Login To HSL Map Publisher Dev
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
    Logout From HSL Map Publisher
    
    # Generate from Local environment
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

    # Compare the generated files (all checks in one keyword)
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
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local    include_metadata=True
```

---

## 📊 Pattern Breakdown

### 1️⃣ Settings Section
```robot
*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource
```
✓ Imports Browser library for UI automation  
✓ Imports the resource file containing all keywords

### 2️⃣ Variables Section
```robot
*** Variables ***
${location}    1010107           # Location code
${MATERIAL_TYPE}    stop_posters   # Material type name
```
✓ Location is consistent across all tests  
✓ Material type uses the actual type identifier

### 3️⃣ Test Case: Compare Two Environments

```robot
Compare Dev and Local Material
    [Tags]    local    dev-local    comparison
    [Teardown]    Logout On Teardown
    
    # STEP 1: First Environment
    Login To HSL Map Publisher Dev                              # Login
    Create List And Generate Material    type=${MATERIAL_TYPE}  # Generate
    Logout From HSL Map Publisher                              # Logout
    
    # STEP 2: Second Environment  
    Login To HSL Map Publisher Local                           # Login
    Create List And Generate Material    type=${MATERIAL_TYPE}  # Generate
    Logout From HSL Map Publisher                              # Logout

    # STEP 3: Compare Results
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
```

**Flow:**
1. Login to environment 1 → Generate → Logout
2. Login to environment 2 → Generate → Logout
3. Compare generated files (automatically handles all checks)

### 4️⃣ Test Case: Generate Single Material

```robot
Generate Local Material
    [Tags]    local
    [Teardown]    Logout On Teardown
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher
```

**Flow:**
1. Login → Generate → Logout

### 5️⃣ Test Case: Compare Existing Files

```robot
Just Compare Files
    [Tags]    local    dev-local
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local    include_metadata=True
```

**Flow:**
1. Compare files without generation (uses existing PDFs)

---

## 🔄 How Other Tests Follow the Same Pattern

### stop_posters_prod_and_dev_material.robot

```
✅ SAME PATTERN AS REFERENCE:
   - Login → Generate → Logout (Prod)
   - Login → Generate → Logout (Dev)
   - Compare files using Compare Material keyword

🔄 DIFFERENCES:
   - Uses 'Prod' instead of 'Local' for first environment
   - Uses 'Default' template for Prod (vs 'Testiautomaatio' for Dev)
   - Calls: Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=dev
```

### stop_posters_prod_and_local_material.robot

```
✅ SAME PATTERN AS REFERENCE:
   - Login → Generate → Logout (Prod)
   - Login → Generate → Logout (Local)
   - Compare files using Compare Material keyword

🔄 DIFFERENCES:
   - Uses 'Prod' instead of 'Dev' for first environment
   - Calls: Compare Material    type=${MATERIAL_TYPE}    env1=prod    env2=local
```

### timetables_* files

```
✅ IDENTICAL PATTERN TO stop_posters FILES:
   - Same three test cases (Compare, Generate, Just Compare)
   - Same structure and flow
   - Uses Compare Material keyword

🔄 ONLY DIFFERENCE:
   - ${MATERIAL_TYPE} = "timetables" (instead of "stop_posters")
   - Different material type being tested
```

---

## 📋 Verification Checklist

| Aspect | Reference | stop_posters_* | timetables_* | Status |
|--------|-----------|----------------|--------------|--------|
| Settings section | ✓ | ✓ | ✓ | ✅ |
| Variables (location) | ✓ | ✓ | ✓ | ✅ |
| Variables (MATERIAL_TYPE) | ✓ | ✓ | ✓ | ✅ |
| Login/Generate/Logout cycle | ✓ | ✓ | ✓ | ✅ |
| File paths: `results/${environment}.pdf` | ✓ | ✓ | ✓ | ✅ |
| Compare Material keyword | ✓ | ✓ | ✓ | ✅ |
| Proper tags (environment pairs) | ✓ | ✓ | ✓ | ✅ |
| Teardown: Logout On Teardown | ✓ | ✓ | ✓ | ✅ |

---

## 🎯 Key Takeaways

### The Pattern
1. **Define variables:** location and material type
2. **For each environment:**
   - Login → Create/Generate → Logout
3. **Compare generated files** using the Compare Material keyword

### Why This Works
- ✅ **Consistent:** Same structure for all material types
- ✅ **Maintainable:** `Compare Material` handles all comparison checks
- ✅ **Reusable:** Template can be used for new materials
- ✅ **Traceable:** File names clearly indicate which environment generated them
- ✅ **Reduced Duplication:** No manual file path construction needed

### When to Use This Pattern
- Testing material generation across environments
- Comparing quality/output between environments
- Validating templates with different configurations
- Regression testing material generation

---

## 🚀 For Creating New Tests

Use this as your template:

```robot
*** Settings ***
Library    Browser
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${location}    <LOCATION_CODE>
${MATERIAL_TYPE}    <MATERIAL_TYPE_NAME>

*** Test Cases ***
Compare <Env1> and <Env2> Material
    [Tags]    <env_tag>    <env1>-<env2>    comparison
    [Teardown]    Logout On Teardown
    
    Login To HSL Map Publisher <Env1>
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<TEMPLATE1>    environment=<env1_lower>
    Logout From HSL Map Publisher
    
    Login To HSL Map Publisher <Env2>
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=<TEMPLATE2>    environment=<env2_lower>
    Logout From HSL Map Publisher

    Compare Material    type=${MATERIAL_TYPE}    env1=<env1_lower>    env2=<env2_lower>
```
    Compare Pdf Documents With All Checks    ${file1}    ${file2}
```

