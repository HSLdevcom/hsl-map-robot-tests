# Documentation Index - Keyword Pattern Study

## 📚 All Documentation Files

This index helps you navigate the complete pattern study documentation.

---

## 🚀 START HERE

### For Quick Understanding
👉 **[PATTERN_QUICK_REFERENCE.md](PATTERN_QUICK_REFERENCE.md)**
- 2-minute overview
- Template for new tests
- Key points summary

### For Creating New Tests
👉 **[COMPLETE_PATTERN_GUIDE.md](COMPLETE_PATTERN_GUIDE.md)**
- Full keyword signature
- Complete code examples
- Future development guide

---

## 📖 Detailed Documentation

### KEYWORD_USAGE_PATTERN.md
**Purpose:** Understand how to use the keyword correctly
- Keyword definition and purpose
- Reference implementation
- Best practices checklist
- Standard test templates
- Summary checklist

**When to use:** Learning how to write tests with this keyword

---

### TEST_PATTERN_ANALYSIS.md
**Purpose:** See how tests are structured
- Pattern breakdown by section
- 4 test case types explained
- How other tests follow the pattern
- Verification checklist matrix

**When to use:** Understanding test structure and variations

---

### COMPLETE_PATTERN_GUIDE.md
**Purpose:** Comprehensive production reference
- Keyword definition and parameters
- Reference implementation (full file)
- Execution flow diagrams
- All test cases with code
- Pattern compliance matrix
- Future development guide

**When to use:** Complete reference for everything

---

### REFACTORING_SUMMARY.md
**Purpose:** Understand what changed and why
- File naming changes
- Parameter refactoring details
- Before/after examples
- Benefits of changes

**When to use:** Understanding the refactoring work done

---

## 🗂️ File Organization

```
hsl-map-robot-tests/
├── resources/
│   └── hsl_map_publisher.resource
│       ├── Create List And Generate Material (keyword for generation)
│       └── Compare Material (keyword for comparison)
│
├── tests/hsl_map_publisher/
│   ├── stop_posters/
│   │   ├── stop_posters_prod_and_dev_material.robot
│   │   ├── stop_posters_prod_and_local_material.robot
│   │   └── stop_posters_dev_and_local_material.robot ← REFERENCE TEST
│   │
│   └── timetables/
│       ├── timetables_prod_and_dev_material.robot
│       ├── timetables_prod_and_local_material.robot
│       └── timetables_dev_and_local_material.robot
│
├── DOCUMENTATION_INDEX.md (this file)
├── PATTERN_QUICK_REFERENCE.md
├── KEYWORD_USAGE_PATTERN.md
├── TEST_PATTERN_ANALYSIS.md
├── COMPLETE_PATTERN_GUIDE.md
└── REFACTORING_SUMMARY.md
```

---

## 🎯 Choose Your Path

### I want to...

#### ✅ Create a new material type test
1. Read: [PATTERN_QUICK_REFERENCE.md](PATTERN_QUICK_REFERENCE.md)
2. Copy from: `stop_posters_dev_and_local_material.robot`
3. Reference: [COMPLETE_PATTERN_GUIDE.md](COMPLETE_PATTERN_GUIDE.md) → "For Future Development"

#### ✅ Understand the keyword
1. Read: [KEYWORD_USAGE_PATTERN.md](KEYWORD_USAGE_PATTERN.md)
2. Reference: [COMPLETE_PATTERN_GUIDE.md](COMPLETE_PATTERN_GUIDE.md) → "Keyword Definition & Purpose"

#### ✅ Understand the test structure
1. Read: [TEST_PATTERN_ANALYSIS.md](TEST_PATTERN_ANALYSIS.md)
2. Study: `stop_posters_dev_and_local_material.robot` test file

#### ✅ See the complete picture
1. Read: [COMPLETE_PATTERN_GUIDE.md](COMPLETE_PATTERN_GUIDE.md)
2. Reference: This index for specific topics

#### ✅ Understand what changed in refactoring
1. Read: [REFACTORING_SUMMARY.md](REFACTORING_SUMMARY.md)
2. Compare: Before/after examples in that file

---

## 🔑 Key Concepts Covered

### In All Documents
- ✅ Keyword name and purpose
- ✅ Parameter explanation
- ✅ Pattern compliance

### In KEYWORD_USAGE_PATTERN.md
- ✅ Detailed keyword signature
- ✅ Best practices
- ✅ Test templates

### In TEST_PATTERN_ANALYSIS.md
- ✅ Pattern breakdown
- ✅ Execution flow
- ✅ Variations explained

### In COMPLETE_PATTERN_GUIDE.md
- ✅ Execution flow diagrams
- ✅ All test examples
- ✅ Future development

### In REFACTORING_SUMMARY.md
- ✅ Changes made
- ✅ Before/after comparison
- ✅ Benefits explained

### In PATTERN_QUICK_REFERENCE.md
- ✅ Quick template
- ✅ Parameters table
- ✅ Key points

---

## 📊 Pattern Compliance

**All 6 test files:** ✅ 100% Compliant
- stop_posters: 3 files ✅
- timetables: 3 files ✅

See [COMPLETE_PATTERN_GUIDE.md](COMPLETE_PATTERN_GUIDE.md) → "Pattern Compliance Matrix" for details

---

## 📞 Quick Reference

**Reference Test File:**
```
tests/hsl_map_publisher/stop_posters/stop_posters_dev_and_local_material.robot
```

**Key Keywords in Resource:**
```
resources/hsl_map_publisher.resource:
- Create List And Generate Material
- Compare Material
- Login To HSL Map Publisher [Prod|Dev|Local]
- Logout From HSL Map Publisher
```

**Test Structure:**
- Settings: Library imports and resource
- Variables: location and MATERIAL_TYPE
- Test Cases: Login → Generate → Logout → Compare pattern

---

## ✨ Documentation Quality

| Document | Length | Depth | Best For |
|----------|--------|-------|----------|
| PATTERN_QUICK_REFERENCE | 1-2 min | Overview | Quick lookup |
| KEYWORD_USAGE_PATTERN | 5 min | Practical | Writing tests |
| TEST_PATTERN_ANALYSIS | 10 min | Detailed | Understanding structure |
| COMPLETE_PATTERN_GUIDE | 20 min | Comprehensive | Full reference |
| REFACTORING_SUMMARY | 5 min | Historical | Understanding changes |

---

## 🎓 Learning Path

### Beginner (New to this keyword)
1. PATTERN_QUICK_REFERENCE.md
2. TEST_PATTERN_ANALYSIS.md
3. COMPLETE_PATTERN_GUIDE.md

### Intermediate (Familiar, need details)
1. KEYWORD_USAGE_PATTERN.md
2. TEST_PATTERN_ANALYSIS.md

### Advanced (Need complete reference)
1. COMPLETE_PATTERN_GUIDE.md
2. All other docs for specific topics

---

## ✅ Verification Checklist

Before creating new tests, verify:
- [ ] Read PATTERN_QUICK_REFERENCE.md
- [ ] Reviewed reference test file
- [ ] Understand the 4-test-case pattern
- [ ] Know the parameter values
- [ ] Ready to follow template

---

## 📝 File Modification History

| File | Change | Reason |
|------|--------|--------|
| resources/hsl_map_publisher.resource | Extracted PDF comparison into `Compare Material` keyword | Reduce duplication and improve maintainability |
| All 3 comparison test files | Use `Compare Material` instead of manual PDF comparison | Cleaner, more maintainable test code |
| Test files | Added environment pair tags (prod-dev, dev-local, prod-local) | Better test filtering and organization |
| Test files | Renamed keyword from `Create List And Generate Material For Material Type` to `Create List And Generate Material` | Shorter, clearer keyword name |

---

## 🚀 For Contributing

When adding new material types:
1. Follow the pattern documented here
2. Use stop_posters_dev_and_local_material.robot as template
3. Reference COMPLETE_PATTERN_GUIDE.md → "For Future Development"
4. Run pattern compliance check
5. Ensure all 4 test cases are present

---

**Last Updated:** 2026-11-30 (Updated for Compare Material keyword extraction)
**Documentation Version:** 2.0  
**Pattern Compliance:** ✅ 100%

