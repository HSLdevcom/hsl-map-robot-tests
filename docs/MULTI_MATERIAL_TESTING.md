# Multi-Material Type Testing - Quick Start Guide

## Running Tests

### Run Stop Posters Tests Only
```bash
robot tests/hsl_map_publisher/stop_posters/
```

### Run Timetables Tests Only
```bash
robot tests/hsl_map_publisher/timetables/
```

### Run All Material Types
```bash
robot tests/hsl_map_publisher/
```

### Run Specific Test for Specific Material
```bash
# Stop posters comparison
robot tests/hsl_map_publisher/stop_posters/compare_dev_and_local_material.robot

# Timetables comparison
robot tests/hsl_map_publisher/timetables/compare_dev_and_local_material.robot
```

### Run with Tags
```bash
# Run only comparison tests for stop_posters
robot -t comparison tests/hsl_map_publisher/stop_posters/

# Run only local tests for timetables
robot -t local tests/hsl_map_publisher/timetables/
```

---

## Understanding the Structure

### Material Type Suite Variables
Each material type suite has an `__init__.robot` that sets the material type:

- **stop_posters**: `${MATERIAL_TYPE} = stop_posters`
- **timetables**: `${MATERIAL_TYPE} = timetables`

Tests automatically inherit this variable.

### Test Code (Same for Both Materials)
Tests use `${MATERIAL_TYPE}` variable, which is inherited from the suite:

```robot
Create List And Generate Material For Material Type    ${MATERIAL_TYPE}    location=1010107
${file1}=    Set Variable    results/${MATERIAL_TYPE}/${location}-Reference.pdf
```

When run in `stop_posters/` suite, `${MATERIAL_TYPE}` = `stop_posters`  
When run in `timetables/` suite, `${MATERIAL_TYPE}` = `timetables`

### File Organization
Results are automatically organized by material type:

```
results/
├── stop_posters/
│   ├── 1010107-Reference.pdf
│   ├── 1010107-Candidate.pdf
│   └── 1010107-Local.pdf
└── timetables/
    ├── 1010107-Reference.pdf
    ├── 1010107-Candidate.pdf
    └── 1010107-Local.pdf
```

---

## Parameterized Keywords

New keywords that handle material types:

### Get Material Config
```robot
${config}=    Get Material Config    ${material_type}
```
Returns configuration dict for the material type.

### Get List Filename For Material
```robot
${filename}=    Get List Filename For Material    ${material_type}
```
Generates filename with material type prefix: `{material_type}-testautomation-{date}`

### Create List For Material
```robot
Create List For Material    ${material_type}
```
Creates a list for the specified material type.

### Delete List For Material
```robot
Delete List For Material    ${material_type}
```
Deletes the list for the specified material type.

### Create List And Generate Material For Material Type
```robot
Create List And Generate Material For Material Type    ${material_type}    location=1010107    type=Reference    template=Default
```
Full workflow: create list, generate material, download PDF.

### Generate And Download Material For Material Type
```robot
Generate And Download Material For Material Type    ${material_type}    location=1010107    type=Reference    template=Default
```
Generates and downloads material, automatically organizing files by material type.

---

## Adding a New Material Type

When you need to add a third material type (e.g., "maps"):

### 1. Add to MATERIAL_CONFIG
In `resources/variables.py`:
```python
MATERIAL_CONFIG = {
    "stop_posters": {...},
    "timetables": {...},
    "maps": {  # NEW
        "id": "maps",
        "name": "Maps",
        "results_dir": "results/maps",
    }
}
```

### 2. Create Suite Init File
Create `tests/hsl_map_publisher/maps/__init__.robot`:
```robot
*** Settings ***
Resource    ../../../resources/hsl_map_publisher.resource

*** Variables ***
${MATERIAL_TYPE}    maps
```

### 3. Copy Test Files
```bash
cp tests/hsl_map_publisher/timetables/*.robot tests/hsl_map_publisher/maps/
```

Done! Tests will work immediately with the new material type. ✅

---

## Handling Material-Specific Selector Differences

Currently all selectors are identical. When they differ:

### Option 1: Conditional Logic (Recommended)
Update keywords to check material type:

```robot
Generate And Download Material For Material Type
    [Arguments]    ${material_type}    ...
    
    IF    '${material_type}' == 'timetables'
        Wait For Elements State    [data-cy="timetable-generate"]    visible
    ELSE
        Wait For Elements State    [data-cy="generate"]    visible
    END
```

### Option 2: Config-Based Selectors
Add selectors to MATERIAL_CONFIG in `variables.py`:

```python
MATERIAL_CONFIG = {
    "stop_posters": {
        "results_dir": "results/stop_posters",
        "generate_selector": "[data-cy='generate']",
    },
    "timetables": {
        "results_dir": "results/timetables",
        "generate_selector": "[data-cy='timetable-generate']",
    }
}
```

Then use in keywords:
```robot
${selector}=    Evaluate    ${config}.get('generate_selector', '[data-cy="generate"]')
Wait For Elements State    ${selector}    visible
```

---

## Backward Compatibility

Old tests in `tests/hsl_map_publisher/` root directory still work:
```bash
robot tests/hsl_map_publisher/compare_dev_and_local_material.robot
```

These use the old keywords (`Create List And Generate Material`), which are unchanged. ✅

---

## Useful Commands

### Verify Syntax
```bash
robot --dryrun tests/hsl_map_publisher/stop_posters/
robot --dryrun tests/hsl_map_publisher/timetables/
```

### Run with Debug Output
```bash
robot -v LOG_LEVEL:DEBUG tests/hsl_map_publisher/stop_posters/
```

### Generate Custom Report
```bash
robot --report custom_report.html tests/hsl_map_publisher/stop_posters/
```

### Run Multiple Tags
```bash
robot -i local -i dev-local tests/hsl_map_publisher/
```

---

## Troubleshooting

### "No such file: results/{material_type}/..."
Make sure the test ran and the results directory was created.

### "No keyword with name 'Create List And Generate Material For Material Type'"
Verify `resources/hsl_map_publisher.resource` has the new keywords (should be at lines 189+).

### Tests pass but files aren't in expected location
Verify file paths use `${MATERIAL_TYPE}` variable:
```robot
${file}=    Set Variable    results/${MATERIAL_TYPE}/${location}-Reference.pdf
```

### Material type variable empty
Verify suite `__init__.robot` sets `${MATERIAL_TYPE}` variable correctly.

---

## Next Steps

1. ✅ Implementation complete
2. ⏭️ Test run with actual browser
3. ⏭️ When selectors differ, add conditional logic to keywords
4. ⏭️ Optionally remove old test files from root
5. ⏭️ Update CI/CD configuration

---

## Questions?

Refer to:
- [FINAL_IMPLEMENTATION_PLAN.md](../FINAL_IMPLEMENTATION_PLAN.md) - Complete strategy
- [visual_guide.md](../visual_guide.md) - Before/after examples
- [implementation_checklist.md](../implementation_checklist.md) - Task reference
