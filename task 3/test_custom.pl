% ==========================================
% TEST QUERIES FOR CUSTOM FAMILY TREE
% ==========================================

:- write('========================================'), nl,
   write('TESTING CUSTOM FAMILY TREE'), nl,
   write('========================================'), nl, nl.

% Load the custom family tree
:- ['custom_family_tree.pl'].

% Test Grandfather Relationship
:- write('1. GRANDFATHER TEST:'), nl,
   write('   Is James the grandfather of Daniel? '),
   (grandfather(james, daniel) -> write('YES') ; write('NO')), nl,
   write('   James\'s grandchildren: '),
   findall(X, grandchild(X, james), GrandChildren),
   write(GrandChildren), nl, nl.

% Test Grandmother Relationship
:- write('2. GRANDMOTHER TEST:'), nl,
   write('   Is Margaret the grandmother of Emily? '),
   (grandmother(margaret, emily) -> write('YES') ; write('NO')), nl,
   write('   Margaret\'s grandchildren: '),
   findall(X, grandchild(X, margaret), GrandChildren2),
   write(GrandChildren2), nl, nl.

% Test Parent-Child Relationships
:- write('3. PARENT-CHILD TEST:'), nl,
   write('   William\'s children: '),
   findall(X, child(X, william), WilliamKids),
   write(WilliamKids), nl,
   write('   Susan\'s children: '),
   findall(X, child(X, susan), SusanKids),
   write(SusanKids), nl, nl.

% Test Grandchild Relationships
:- write('4. GRANDCHILD TEST:'), nl,
   write('   Is Joshua a grandchild of William? '),
   (grandchild(joshua, william) -> write('YES') ; write('NO')), nl,
   write('   Count of William\'s grandchildren: '),
   count_grandchildren(william, Count),
   write(Count), nl, nl.

% Test Cousin Relationships
:- write('5. COUSIN TEST:'), nl,
   write('   Are Daniel and Matthew cousins? '),
   (cousin(daniel, matthew) -> write('YES') ; write('NO')), nl,
   write('   Daniel\'s cousins: '),
   findall(X, cousin(X, daniel), DanielCousins),
   write(DanielCousins), nl, nl.

% Test Uncle Relationships
:- write('6. UNCLE TEST:'), nl,
   write('   Is David an uncle to Daniel? '),
   (uncle(david, daniel) -> write('YES') ; write('NO')), nl,
   write('   Daniel\'s uncles: '),
   findall(X, uncle(X, daniel), Uncles),
   write(Uncles), nl, nl.

% Test Aunt Relationships
:- write('7. AUNT TEST:'), nl,
   write('   Is Jennifer an aunt to Daniel? '),
   (aunt(jennifer, daniel) -> write('YES') ; write('NO')), nl,
   write('   Daniel\'s aunts: '),
   findall(X, aunt(X, daniel), Aunts),
   write(Aunts), nl, nl.

% Test Sibling Relationships
:- write('8. SIBLING TEST:'), nl,
   write('   Are Daniel and Emily siblings? '),
   (sibling(daniel, emily) -> write('YES') ; write('NO')), nl,
   write('   Emily\'s siblings: '),
   findall(X, sibling(X, emily), Siblings),
   write(Siblings), nl, nl.

% Test Complex Relationships
:- write('9. MULTI-GENERATION TEST:'), nl,
   write('   Is James an ancestor of Joshua? '),
   (ancestor(james, joshua) -> write('YES') ; write('NO')), nl,
   write('   All descendants of James: '),
   findall(X, descendant(X, james), Descendants),
   write(Descendants), nl, nl.

% Summary Statistics
:- write('10. FAMILY STATISTICS:'), nl,
   write('   Number of James\'s children: '),
   count_children(james, JamesKidsCount),
   write(JamesKidsCount), nl,
   write('   Number of James\'s grandchildren: '),
   count_grandchildren(james, JamesGrandCount),
   write(JamesGrandCount), nl,
   write('   Number of William\'s children: '),
   count_children(william, WilliamKidsCount),
   write(WilliamKidsCount), nl, nl.

:- write('========================================'), nl,
   write('ALL TESTS COMPLETE'), nl,
   write('========================================'), nl, nl.

% Exit after running tests
:- halt.
