PEDAC

P
Write a program that calculates the Hamming distance between two DNA strands. Match up to the length of the shorter str if two strs are of different lengths.

Input: Two strs (can be different lengths) of uppercase A, T, C, and Gs
Output: Int that is the number of different characters at shared locations

E
- A DNA class
- #initialize accepts a str of ATCGs
- DNA#hamming_distance that accepts another str of ATCGs and returns an int representing Hamming distance

D
Input: Two strs
Output: An int

A
- Initialize a result var that points to 0
- Iterate over the indices of the shorter str
  - Increment result by 1 if the chars at current index are different
- Return result
