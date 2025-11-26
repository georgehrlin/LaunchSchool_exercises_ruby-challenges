PEDAC

P
Write a program that takes a word and a list of anagrams, and selects the correct sublist that contains the anagrams of the world.
- Case-insensitive!
- A word cannot be an anagram of itself!

Input: A str and an arr of strs
Output: An arr that is a subarr of input arr containing all the anagrams of input str

E
- Create an `Anagram` class
- `Anagram#initialize` accepts and stores a str that is the input str
- `Anagram#match` accepts an arr of strs, does anagram comparison, and returns a subarr of anagrams of input str

D
Input: A str and an arr of strs
Output: An arr

A
Algorithm for `match`
- Return a new arr by filtering out all the strs inside input arr that are the same as the input str after they are all "sorted"