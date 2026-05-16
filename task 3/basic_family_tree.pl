% Basic Family Tree Program
% Facts about parents

% male/female facts
male(john).
male(bob).
male(tom).
male(mike).

female(mary).
female(ann).
female(lisa).
female(sue).

% parent(Parent, Child) facts
parent(john, bob).
parent(mary, bob).
parent(john, ann).
parent(mary, ann).
parent(bob, tom).
parent(lisa, tom).
parent(bob, sue).
parent(lisa, sue).

% Rules
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

child(X, Y) :- parent(Y, X).

son(X, Y) :- child(X, Y), male(X).
daughter(X, Y) :- child(X, Y), female(X).

grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

grandchild(X, Y) :- grandparent(Y, X).

sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).
