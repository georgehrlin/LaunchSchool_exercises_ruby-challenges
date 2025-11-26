PEDAC

P
Write a program that converts modern decimal numbers into their Roman number equivalents.
Input maxes out at 3000.

I    -> 1
II   -> 2
III  -> 3
IV   -> 4
V    -> 5
VI   -> 6
VII  -> 7
VIII -> 8
IX   -> 9
X    -> 10
XI   -> 11
IXX  -> 19 ?
XL   -> 40
L    -> 50
LX   -> 60
XC   -> 90
C    -> 100
CD   -> 400
D    -> 500
M    -> 1000

I  -> 1  ~ III -> 3
IV -> 4  ~  V  -> 5  ~ VIII -> 8
IX -> 9  ~  X -> 10  ~ XIV  -> 14 ~ XV -> 15
L -> 50
C -> 100
D -> 500
M -> 1000

Input: An int <= 3000
Output: A str that is the Roman number equivalent of input int

E
- Create a `RomanNumeral` class
- `#initialize` accepts an int that is the decimal number and stores it
- `#to_roman` returns a str that is the Roman number equivalent

D
Input: An int
Output: A str

A
Algorithm for `RomanNumeral#to_roman`
- Converts input int a str of individual digits
- Determine decimal place of each digit based on size and then index
  - If str size is 4, digit at index 0 is thousands, etc.
  - Convert and constrcut result str
    - Use constants to store Roman numerals for conversion
    - Thousands: 1 -> M, 2 -> MM etc.
- Return result str
