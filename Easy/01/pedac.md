PEDAC

P
Write a program that determines whether a triangle is equilateral, isoceles, or scalene

Input: Three ints that are the sides of a triangle
Output: One of three strings that is the type of the triangle

Raise error when the input sides cannot make a triangle

D
Input: Three ints
Output: A str

A
- Check if input ints can be sides of a triangle
  - All ints > 0
  - Sum of any two sides must be > third
- Determine type of triangle
  - IF All sides the same -> equilateral
  - ELSIF Two sides the same -> isosceles
  - ELSE -> scalene

- Create a Triangle class
  - #kind: returns a str that is the type of triangle
  - #initialize raises ArgumentError when input ints cannot make a triangle