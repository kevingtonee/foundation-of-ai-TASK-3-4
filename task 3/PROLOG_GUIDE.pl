% ==========================================
% PROLOG FAMILY TREE - USER GUIDE
% ==========================================

% HOW TO RUN THE PROGRAMS:
% ==========================================

% 1. Start SWI-Prolog:
%    $ swipl

% 2. Load a family tree file:
%    ?- ['basic_family_tree.pl'].
%    or
%    ?- ['custom_family_tree.pl'].

% 3. Run queries (examples below)

% 4. Exit Prolog:
%    ?- halt.


% ==========================================
% SAMPLE QUERIES FOR CUSTOM FAMILY TREE
% ==========================================

% QUERY 1: Check if someone is a grandfather
% ?- grandfather(james, daniel).
% Expected: true

% QUERY 2: Find all grandchildren of James
% ?- grandchild(X, james).
% Press ; to see next result, or . to stop

% QUERY 3: List all grandchildren at once
% ?- findall(X, grandchild(X, james), Grandchildren).
% Expected: Grandchildren = [daniel, emily, christopher, matthew, jessica]

% QUERY 4: Check cousin relationship
% ?- cousin(daniel, matthew).
% Expected: true

% QUERY 5: Find all cousins of Daniel
% ?- findall(X, cousin(X, daniel), Cousins).

% QUERY 6: Check uncle relationship
% ?- uncle(david, daniel).
% Expected: true

% QUERY 7: Find all uncles of Daniel
% ?- findall(X, uncle(X, daniel), Uncles).

% QUERY 8: Check aunt relationship
% ?- aunt(jennifer, daniel).
% Expected: true

% QUERY 9: Find all aunts of Emily
% ?- findall(X, aunt(X, emily), Aunts).

% QUERY 10: Check sibling relationship
% ?- sibling(daniel, emily).
% Expected: true

% QUERY 11: Find all siblings of Christopher
% ?- findall(X, sibling(X, christopher), Siblings).

% QUERY 12: Count children of William
% ?- count_children(william, Count).
% Expected: Count = 3

% QUERY 13: Count grandchildren of James
% ?- count_grandchildren(james, Count).
% Expected: Count = 5

% QUERY 14: Check if James is ancestor of Joshua
% ?- ancestor(james, joshua).
% Expected: true

% QUERY 15: Find all descendants of James
% ?- findall(X, descendant(X, james), Descendants).

% QUERY 16: Who are the parents of Daniel?
% ?- parent(X, daniel).
% Press ; for next result

% QUERY 17: Who is the father of Emily?
% ?- father(X, emily).
% Expected: X = william

% QUERY 18: Who is the mother of Christopher?
% ?- mother(X, christopher).
% Expected: X = susan

% QUERY 19: Is Olivia a granddaughter of William?
% ?- granddaughter(olivia, william).
% Expected: true

% QUERY 20: Who are all the males in the family?
% ?- findall(X, male(X), Males).

% QUERY 21: Who are all the females in the family?
% ?- findall(X, female(X), Females).

% QUERY 22: Find all father-child pairs
% ?- father(F, C).
% Press ; to see all pairs

% QUERY 23: Which children does Susan have?
% ?- children_of(susan, Kids).
% Expected: Kids = [daniel, emily, christopher]

% QUERY 24: Who are Matthew's siblings?
% ?- siblings_of(matthew, Sibs).

% QUERY 25: Find all grandmother-grandchild relationships
% ?- grandmother(G, C).
% Press ; for all results


% ==========================================
% ADVANCED QUERIES
% ==========================================

% Find people with exactly 3 children
% ?- findall(X, (count_children(X, 3)), Parents).

% Find all grandparent-grandchild pairs
% ?- findall([GP, GC], grandparent(GP, GC), Pairs).

% Find common ancestors of Daniel and Matthew
% ?- ancestor(X, daniel), ancestor(X, matthew).

% Find generation 1 (grandparents)
% ?- grandparent(X, _), \+ parent(_, X).

% Check if two people are related
% ?- (ancestor(james, joshua) ; ancestor(joshua, james)).


% ==========================================
% TIPS FOR USING PROLOG
% ==========================================

% - Variables start with UPPERCASE (X, Y, Person, Child)
% - Facts and predicates start with lowercase (parent, male, james)
% - Use \= for "not equal"
% - Use ; in the interpreter to see more results
% - Use . to stop seeing more results
% - Press Ctrl+C twice to exit a query
% - Use findall/3 to collect all solutions
% - Use _ (underscore) as anonymous variable


% ==========================================
% FAMILY TREE STRUCTURE
% ==========================================

/*
GENERATION 1 (Grandparents):
  - James & Margaret (couple)
  - Robert & Elizabeth (couple)

GENERATION 2 (Parents/Aunts/Uncles):
  - William & Susan (couple) - children of James/Margaret and Robert/Elizabeth
  - David & Patricia (couple) - children of James/Margaret
  - Jennifer (single parent) - child of Robert/Elizabeth
  - Michael (single parent) - child of Robert/Elizabeth

GENERATION 3 (Children/Cousins):
  - Daniel, Emily, Christopher - children of William & Susan
  - Matthew, Jessica - children of David & Patricia
  - Sarah, Amanda - children of Jennifer
  - Andrew - child of Michael

GENERATION 4 (Grandchildren):
  - Joshua, Olivia - children of Daniel
  - Benjamin, Sophia - children of Emily
*/
