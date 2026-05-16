% ==========================================
% COMPREHENSIVE FAMILY TREE
% Contains: grandparents, parents, children, 
% grandchildren, cousins, uncles, and aunts
% ==========================================

% GENDER FACTS
% ==========================================
male(james).      % Grandfather (Generation 1)
male(robert).     % Grandfather (Generation 1)
male(william).    % Father (Generation 2)
male(david).      % Uncle (Generation 2)
male(michael).    % Uncle (Generation 2)
male(daniel).     % Child (Generation 3)
male(christopher). % Child (Generation 3)
male(matthew).    % Cousin (Generation 3)
male(andrew).     % Cousin (Generation 3)
male(joshua).     % Grandchild (Generation 4)
male(benjamin).   % Grandchild (Generation 4)

female(margaret).  % Grandmother (Generation 1)
female(elizabeth). % Grandmother (Generation 1)
female(susan).     % Mother (Generation 2)
female(jennifer).  % Aunt (Generation 2)
female(patricia).  % Aunt (Generation 2)
female(emily).     % Child (Generation 3)
female(sarah).     % Child (Generation 3)
female(jessica).   % Cousin (Generation 3)
female(amanda).    % Cousin (Generation 3)
female(olivia).    % Grandchild (Generation 4)
female(sophia).    % Grandchild (Generation 4)

% PARENT-CHILD RELATIONSHIPS
% ==========================================
% Generation 1 to Generation 2
parent(james, william).
parent(margaret, william).
parent(james, david).
parent(margaret, david).
parent(robert, susan).
parent(elizabeth, susan).
parent(robert, jennifer).
parent(elizabeth, jennifer).
parent(robert, michael).
parent(elizabeth, michael).

% Generation 2 to Generation 3
parent(william, daniel).
parent(susan, daniel).
parent(william, emily).
parent(susan, emily).
parent(william, christopher).
parent(susan, christopher).

parent(david, matthew).
parent(patricia, matthew).
parent(david, jessica).
parent(patricia, jessica).

parent(jennifer, sarah).
parent(jennifer, amanda).

parent(michael, andrew).

% Generation 3 to Generation 4
parent(daniel, joshua).
parent(daniel, olivia).
parent(emily, benjamin).
parent(emily, sophia).

% MARRIAGE RELATIONSHIPS (Optional - for completeness)
% ==========================================
married(james, margaret).
married(margaret, james).
married(robert, elizabeth).
married(elizabeth, robert).
married(william, susan).
married(susan, william).
married(david, patricia).
married(patricia, david).

% BASIC RELATIONSHIP RULES
% ==========================================

% Father and Mother
father(X, Y) :- 
    parent(X, Y), 
    male(X).

mother(X, Y) :- 
    parent(X, Y), 
    female(X).

% Child relationships
child(X, Y) :- 
    parent(Y, X).

son(X, Y) :- 
    child(X, Y), 
    male(X).

daughter(X, Y) :- 
    child(X, Y), 
    female(X).

% GRANDPARENT RELATIONSHIPS
% ==========================================

grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

grandfather(X, Z) :- 
    grandparent(X, Z), 
    male(X).

grandmother(X, Z) :- 
    grandparent(X, Z), 
    female(X).

grandchild(X, Y) :- 
    grandparent(Y, X).

grandson(X, Y) :- 
    grandchild(X, Y), 
    male(X).

granddaughter(X, Y) :- 
    grandchild(X, Y), 
    female(X).

% SIBLING RELATIONSHIPS
% ==========================================

% Siblings share at least one parent
sibling(X, Y) :- 
    parent(Z, X), 
    parent(Z, Y), 
    X \= Y.

% Full siblings share both parents
full_sibling(X, Y) :- 
    parent(Father, X), 
    parent(Father, Y),
    parent(Mother, X), 
    parent(Mother, Y),
    Father \= Mother,
    X \= Y.

brother(X, Y) :- 
    sibling(X, Y), 
    male(X).

sister(X, Y) :- 
    sibling(X, Y), 
    female(X).

% AUNT AND UNCLE RELATIONSHIPS
% ==========================================

% Aunt: female sibling of parent OR spouse of uncle
aunt(X, Y) :- 
    parent(Z, Y), 
    sister(X, Z).

aunt(X, Y) :- 
    parent(Z, Y), 
    brother(W, Z),
    married(W, X).

% Uncle: male sibling of parent OR spouse of aunt
uncle(X, Y) :- 
    parent(Z, Y), 
    brother(X, Z).

uncle(X, Y) :- 
    parent(Z, Y), 
    sister(W, Z),
    married(W, X).

% NIECE AND NEPHEW RELATIONSHIPS
% ==========================================

niece(X, Y) :- 
    (aunt(Y, X); uncle(Y, X)), 
    female(X).

nephew(X, Y) :- 
    (aunt(Y, X); uncle(Y, X)), 
    male(X).

% COUSIN RELATIONSHIPS
% ==========================================

% Cousins share grandparents but not parents
cousin(X, Y) :- 
    grandparent(Z, X), 
    grandparent(Z, Y),
    parent(P1, X),
    parent(P2, Y),
    P1 \= P2,
    X \= Y.

first_cousin(X, Y) :- 
    cousin(X, Y).

% ANCESTOR AND DESCENDANT RELATIONSHIPS
% ==========================================

ancestor(X, Y) :- 
    parent(X, Y).

ancestor(X, Y) :- 
    parent(X, Z), 
    ancestor(Z, Y).

descendant(X, Y) :- 
    ancestor(Y, X).

% UTILITY QUERIES
% ==========================================

% Find all children of a person
children_of(Parent, Children) :- 
    findall(Child, child(Child, Parent), Children).

% Find all siblings of a person
siblings_of(Person, Siblings) :- 
    findall(Sibling, sibling(Sibling, Person), Siblings).

% Find all cousins of a person
cousins_of(Person, Cousins) :- 
    findall(Cousin, cousin(Cousin, Person), Cousins).

% Find all descendants of a person
descendants_of(Person, Descendants) :- 
    findall(Descendant, descendant(Descendant, Person), Descendants).

% Count relationships
count_children(Person, Count) :- 
    findall(Child, child(Child, Person), Children),
    length(Children, Count).

count_grandchildren(Person, Count) :- 
    findall(Grandchild, grandchild(Grandchild, Person), Grandchildren),
    length(Grandchildren, Count).

% SAMPLE QUERIES TO TRY:
% ==========================================
% ?- father(william, daniel).           % Is William the father of Daniel?
% ?- mother(susan, emily).              % Is Susan the mother of Emily?
% ?- grandfather(james, daniel).        % Is James the grandfather of Daniel?
% ?- grandmother(margaret, emily).      % Is Margaret the grandmother of Emily?
% ?- grandchild(joshua, james).         % Is Joshua a grandchild of James?
% ?- sibling(daniel, emily).            % Are Daniel and Emily siblings?
% ?- cousin(daniel, matthew).           % Are Daniel and Matthew cousins?
% ?- uncle(david, daniel).              % Is David an uncle to Daniel?
% ?- aunt(jennifer, daniel).            % Is Jennifer an aunt to Daniel?
% ?- children_of(william, X).           % Who are William's children?
% ?- cousins_of(daniel, X).             % Who are Daniel's cousins?
% ?- count_grandchildren(james, X).     % How many grandchildren does James have?
