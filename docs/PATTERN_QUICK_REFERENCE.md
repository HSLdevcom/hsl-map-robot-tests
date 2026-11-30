# Quick Reference: Keyword Usage Pattern

## 🎯 At a Glance

**Reference Test:** `stop_posters_dev_and_local_material.robot` → "Compare Dev and Local Material" test case

**Pattern:** Login → Generate → Logout → Compare

**Result Files:** `results/{environment}.pdf`

---

## 📋 Test Structure Template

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
    
    # Generate from Dev
    Login To HSL Map Publisher Dev
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
    Logout From HSL Map Publisher
    
    # Generate from Local
    Login To HSL Map Publisher Local
    Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=local
    Logout From HSL Map Publisher

    # Compare - all checks in one keyword
    Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
```

---

## 🔑 Keyword Essentials

### Generate Keyword
```robot
Create List And Generate Material    type=${MATERIAL_TYPE}    location=${location}    template=Testiautomaatio    environment=dev
```

**Parameters:**
| Parameter | Value | Purpose |
|-----------|-------|---------|
| `type=` | "stop_posters" | Material type |
| `location=` | "1010107" | Location code |
| `template=` | "Testiautomaatio" or "Default" | UI template |
| `environment=` | "dev", "prod", or "local" | Environment to use |

**Result:** Saves PDF as `results/{environment}.pdf`

### Compare Keyword
```robot
Compare Material    type=${MATERIAL_TYPE}    env1=dev    env2=local
```

**Parameters:**
| Parameter | Value | Purpose |
|-----------|-------|---------|
| `type=` | "stop_posters" | Material type (for config) |
| `env1=` | "dev" | First environment name |
| `env2=` | "local" | Second environment name |
| `include_metadata=` | True/False | Optional: compare metadata (default: False) |

**Runs:** Text, structure, images, fonts, and signatures comparisons

---

## ✅ All Compliant Tests

```
stop_posters/
├── stop_posters_prod_and_dev_material.robot
├── stop_posters_prod_and_local_material.robot
├── stop_posters_dev_and_local_material.robot       ← REFERENCE

timetables/
├── timetables_prod_and_dev_material.robot
├── timetables_prod_and_local_material.robot
└── timetables_dev_and_local_material.robot
```

**Status:** ✅ 100% Compliant with pattern

---

## 🚀 For New Tests

1. Create folder: `tests/hsl_map_publisher/<new_material>/`
2. Create files for environment pairs (e.g., `<material>_dev_and_local_material.robot`)
3. Use template above with your material type
4. Done!

---

## 💡 Key Points

- ✅ `Compare Material` handles all five comparison checks automatically
- ✅ File naming follows pattern: `results/{environment}.pdf`
- ✅ Prod uses "Default" template, Dev/Local use "Testiautomaatio"
- ✅ All tests follow identical structure
- ✅ Tags show environment pairs: `dev-local`, `prod-dev`, `prod-local`
- ✅ Fully automated with keyword teardown

