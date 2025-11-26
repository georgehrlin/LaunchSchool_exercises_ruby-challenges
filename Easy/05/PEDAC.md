PEDAC

P
Write a program that calculates the Scrabble score of a word.

Input: A str
Output: An int that is the Scrabble score of the input str

Letter	Value
A, E, I, O, U, L, N, R, S, T	1
D, G	2
B, C, M, P	3
F, H, V, W, Y	4
K	5
J, X	8
Q, Z	10

E
- Create a `Scrabble` class
- `Scrabble#initialize` accepts and stores a word str
- `Scrabble#score` computes and returns the Scrabble score of the word str