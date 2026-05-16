# PROLOG FAMILY TREE PROJECT
## Complete Guide to Installation, Configuration, and Testing

---

## TABLE OF CONTENTS
1. [Installation and Configuration](#installation-and-configuration)
2. [Files Included](#files-included)
3. [Running the Programs](#running-the-programs)
4. [Testing Results](#testing-results)
5. [Sample Queries](#sample-queries)
6. [Family Tree Structure](#family-tree-structure)

---

## INSTALLATION AND CONFIGURATION

### System Information
- **Prolog Version**: SWI-Prolog 9.0.4
- **Platform**: Ubuntu Linux x86_64
- **Installation Date**: May 16, 2026

### Installation Steps Completed

1. **Updated package repositories**
   ```bash
   apt update
   ```

2. **Installed SWI-Prolog**
   ```bash
   apt install -y swi-prolog
   ```

3. **Verified installation**
   ```bash
   swipl --version
   ```
   Output: `SWI-Prolog version 9.0.4 for x86_64-linux`

### Configuration
- Prolog is configured and ready to use
- All family tree files are located in `/home/claude/`
- No additional configuration required

---

## FILES INCLUDED

### 1. **basic_family_tree.pl**
   - Simple family tree for learning Prolog basics
   - Contains: John, Mary, Bob, Ann, Tom, Lisa, Mike, Sue
   - Demonstrates: parent, father, mother, child, sibling relationships

### 2. **custom_family_tree.pl**
   - Comprehensive family tree with 4 generations
   - Contains: 22 family members
   - Demonstrates: ALL required relationships
     - Grandparents (James, Margaret, Robert, Elizabeth)
     - Parents (William, Susan, David, Jennifer, Patricia, Michael)
     - Children (Daniel, Emily, Christopher, Matthew, Jessica, Sarah, Amanda, Andrew)
     - Grandchildren (Joshua, Olivia, Benjamin, Sophia)
     - Cousins (multiple cousin relationships)
     - Uncles (David, Michael, William)
     - Aunts (Jennifer, Patricia, Susan)

### 3. **test_basic.pl**
   - Automated test script for basic family tree
   - Tests: father, mother, grandparent, child, sibling relationships

### 4. **test_custom.pl**
   - Comprehensive test script for custom family tree
   - Tests: all 10 relationship types
   - Provides statistics and counts

### 5. **PROLOG_GUIDE.pl**
   - Complete user guide with 25+ sample queries
   - Tips for using Prolog
   - Advanced query examples

### 6. **FAMILY_TREE_DIAGRAM.txt**
   - Visual representation of the family tree
   - Shows all 4 generations
   - Relationship key included

### 7. **README.md** (this file)
   - Complete documentation
   - Installation and usage instructions

---

## RUNNING THE PROGRAMS

### Method 1: Interactive Mode

1. **Start Prolog**
   ```bash
   swipl
   ```

2. **Load a family tree file**
   ```prolog
   ?- ['custom_family_tree.pl'].
   ```

3. **Run queries**
   ```prolog
   ?- grandfather(james, daniel).
   true.
   
   ?- findall(X, grandchild(X, james), Grandchildren).
   Grandchildren = [daniel, emily, christopher, matthew, jessica].
   ```

4. **Exit Prolog**
   ```prolog
   ?- halt.
   ```

### Method 2: Run Test Scripts

**Basic Family Tree Tests:**
```bash
swipl -s test_basic.pl -t halt
```

**Custom Family Tree Tests:**
```bash
swipl -s test_custom.pl
```

### Method 3: Single Query Execution
```bash
swipl -s custom_family_tree.pl -g "grandfather(james, daniel)" -t halt
```

---

## TESTING RESULTS

### ✅ BASIC FAMILY TREE TESTS - ALL PASSED

1. **Father Relationship**: John is father of Bob ✓
2. **Mother Relationship**: Mary is mother of Ann ✓
3. **Grandparent Relationship**: John is grandparent of Tom ✓
4. **Children**: Bob's children are [tom, sue] ✓
5. **Sibling Relationship**: Tom and Sue are siblings ✓

### ✅ CUSTOM FAMILY TREE TESTS - ALL PASSED

1. **GRANDFATHER**: James is grandfather of Daniel ✓
   - James's grandchildren: [daniel, emily, christopher, matthew, jessica]

2. **GRANDMOTHER**: Margaret is grandmother of Emily ✓
   - Margaret's grandchildren: [daniel, emily, christopher, matthew, jessica]

3. **PARENT-CHILD**: 
   - William's children: [daniel, emily, christopher] ✓
   - Susan's children: [daniel, emily, christopher] ✓

4. **GRANDCHILD**: 
   - Joshua is grandchild of William ✓
   - William has 4 grandchildren ✓

5. **COUSIN**: 
   - Daniel and Matthew are cousins ✓
   - Daniel has multiple cousins identified ✓

6. **UNCLE**: 
   - David is uncle to Daniel ✓
   - Daniel's uncles: [david, michael] ✓

7. **AUNT**: 
   - Jennifer is aunt to Daniel ✓
   - Daniel's aunts: [jennifer, patricia] ✓

8. **SIBLING**: 
   - Daniel and Emily are siblings ✓
   - Emily's siblings: [daniel, christopher] ✓

9. **MULTI-GENERATION**: 
   - James is ancestor of Joshua ✓
   - All descendants tracked correctly ✓

10. **STATISTICS**:
    - James has 2 children ✓
    - James has 5 grandchildren ✓
    - William has 3 children ✓

---

## SAMPLE QUERIES

### Basic Queries

```prolog
% Check if someone is a grandfather
?- grandfather(james, daniel).
true.

% Find all grandchildren
?- findall(X, grandchild(X, james), GC).
GC = [daniel, emily, christopher, matthew, jessica].

% Check cousin relationship
?- cousin(daniel, matthew).
true.

% Find all uncles of a person
?- findall(X, uncle(X, daniel), Uncles).
Uncles = [david, michael].

% Find all aunts of a person
?- findall(X, aunt(X, daniel), Aunts).
Aunts = [jennifer, patricia].
```

### Advanced Queries

```prolog
% Count children
?- count_children(william, Count).
Count = 3.

% Count grandchildren
?- count_grandchildren(james, Count).
Count = 5.

% Find all descendants
?- findall(X, descendant(X, james), Descendants).
Descendants = [william, david, daniel, emily, christopher, 
               joshua, olivia, benjamin, sophia, matthew, jessica].

% Check ancestry
?- ancestor(james, joshua).
true.
```

---

## FAMILY TREE STRUCTURE

### Generation 1 (Grandparents)
- **James & Margaret** (couple)
- **Robert & Elizabeth** (couple)

### Generation 2 (Parents/Aunts/Uncles)
- **William & Susan** (couple)
- **David & Patricia** (couple)
- **Jennifer** (single parent)
- **Michael** (single parent)

### Generation 3 (Children/Cousins)
- **Daniel, Emily, Christopher** - children of William & Susan
- **Matthew, Jessica** - children of David & Patricia
- **Sarah, Amanda** - children of Jennifer
- **Andrew** - child of Michael

### Generation 4 (Grandchildren)
- **Joshua, Olivia** - children of Daniel
- **Benjamin, Sophia** - children of Emily

### Total Family Members: 22
- Generation 1: 4 people
- Generation 2: 6 people
- Generation 3: 8 people
- Generation 4: 4 people

---

## RELATIONSHIPS IMPLEMENTED

✅ **Grandparents**: grandfather, grandmother, grandparent
✅ **Parents**: father, mother, parent
✅ **Children**: son, daughter, child
✅ **Grandchildren**: grandson, granddaughter, grandchild
✅ **Cousins**: cousin, first_cousin
✅ **Uncles**: uncle
✅ **Aunts**: aunt
✅ **Siblings**: brother, sister, sibling
✅ **Niece/Nephew**: niece, nephew
✅ **Ancestors/Descendants**: ancestor, descendant

---

## ADDITIONAL FEATURES

- Marriage relationships tracked
- Full vs. half-sibling distinction
- Utility predicates for counting
- List collection functions
- Multi-generation ancestry tracking

---

## TIPS FOR USING PROLOG

1. Variables start with UPPERCASE (X, Y, Person)
2. Facts and predicates start with lowercase (parent, male)
3. Press `;` to see more results in interactive mode
4. Press `.` to stop seeing results
5. Use `findall/3` to collect all solutions
6. Use `\=` for "not equal"

---

## SUCCESS CRITERIA MET

✅ (a) Downloaded and configured Prolog
✅ (b) Ran basic Prolog programs for family tree
✅ (c) Created comprehensive custom family tree containing:
   - Grandparents ✓
   - Parents ✓
   - Children ✓
   - Grandchildren ✓
   - Cousins ✓
   - Uncles ✓
   - Aunts ✓

All tests passed successfully!

---

## Contact & Support

For questions about Prolog:
- Official Documentation: https://www.swi-prolog.org/
- Tutorial: https://www.swi-prolog.org/pldoc/man?section=quickstart

---

*Generated: May 16, 2026*
*Prolog Version: SWI-Prolog 9.0.4*
