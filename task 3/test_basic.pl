% ==========================================
% TEST QUERIES FOR BASIC FAMILY TREE
% ==========================================

:- write('========================================'), nl,
   write('TESTING BASIC FAMILY TREE'), nl,
   write('========================================'), nl, nl.

% Load the basic family tree
:- ['basic_family_tree.pl'].

:- write('1. Testing father relationship:'), nl,
   write('   Is John the father of Bob? '),
   (father(john, bob) -> write('YES') ; write('NO')), nl, nl.

:- write('2. Testing mother relationship:'), nl,
   write('   Is Mary the mother of Ann? '),
   (mother(mary, ann) -> write('YES') ; write('NO')), nl, nl.

:- write('3. Testing grandparent relationship:'), nl,
   write('   Is John a grandparent of Tom? '),
   (grandparent(john, tom) -> write('YES') ; write('NO')), nl, nl.

:- write('4. Finding all of Bob\'s children:'), nl,
   write('   Bob\'s children: '),
   findall(X, child(X, bob), Children),
   write(Children), nl, nl.

:- write('5. Testing sibling relationship:'), nl,
   write('   Are Tom and Sue siblings? '),
   (sibling(tom, sue) -> write('YES') ; write('NO')), nl, nl.

:- write('========================================'), nl,
   write('BASIC TESTS COMPLETE'), nl,
   write('========================================'), nl, nl.
