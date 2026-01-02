# Description

This project manipulates string.  There are numerous functions.  See the next section for details.

# Objects Created

Objects created:
- String_Data

Public functions
- StrUpCase ( Input_string )
   * Input_string - Char(len=*): the input string
   * Result       - Char(len=len(Input_string): the output string in upper case
- StrLowCase ( Input_string )
   * Input_string - Char(len=*): the input string
   * Result       - Char(len=len(Input_string): the output string in lower case
- White_Space ( Input_string )
   * Input_string - Char(len=*): the input string
   * Result       - Char(len=len(Input_string): the output string with all white space reduced to a single space
- ajustc ( Input_string, Display_Size )
   * Input_string - Char(len=*): the input string
   * Display_Size - ikind: The number of total characters to place the input string into centered
   * Result       - Char(len=len(Input_string): the output string with leading spaces to center the input string in the display size
- String_Compare ( P1, P2, tf )
   * P1     - Char(len=*): string 1 to compare to string 2
   * P2     - Char(len=*): string 2 to compare to string 1
   * tf     - logical, optional: if `.true.`, the default, check if the string are equal.  if `.false.`, check that the string are different
   * Result - logical: `.true.` if they compare (case insensitive and adjusted left) and `.false.` if they do not according to the tf input (default tf is `.true.`)
- String_Unique ( strings )
   * strings - Char(len=*), dimen(:): an array of string that can have duplicate values
   * Result  - Char(len=:), alloc, dimen(:): an array of strings without duplicates
- String_Unique_Number ( strings )
   * strings - Char(len=*), dimen(:): an array of string that can have duplicate values
   * Result  - ikind: The number of strings without duplicates
- Count_Character ( string, char )
   * string - Char(len=*): the input string
   * char   - Char(len=1): the character to count in the string
   * Result - ikind: the number of times that char appears in string
- Character_Index ( string, char )
   * string - Char(len=*): the input string
   * char   - Char(len=1): the character to count in the string
   * Result - ikind, alloc, dimen(:): the indexes where char appears in string

Public subroutines
- none

Public data
- none

# Use

```fortran
Use kind_parameters_mod
Use string_data_mod
!
Integer(KIND=ikind)                            :: num
Integer(KIND=ikind), Allocatable, Dimension(:) :: ians
Character(LEN=64)                              :: a = "QWERTY"
Character(LEN=64)                              :: b = "qwerty"
Character(LEN=64)                              :: c = "Count:the:number:of:colons:in:the:string"
Character(LEN=24),                Dimension(5) :: d = [ "1", "1", "1", "4", "5" ]
Character(LEN=64), Allocatable,   Dimension(:) :: cans
Logical                                        :: ans
Type ( String_Data )                           :: SD
!
ans  = SD%String_Compare ( a, b          )   ! = .true.
ans  = SD%String_Compare ( a, b, .true.  )   ! = .true.
ans  = SD%String_Compare ( a, b, .false. )   ! = .false.
ans  = SD%String_Compare ( a, c, .false. )   ! = .true.
ans  = SD%StrUpCase ( b )                    ! = a
ans  = SD%StrLowCase ( a )                   ! = b
num  = SD%Count_Character ( c, ':' )         ! = 7
ians = SD%Character_Index ( c, ':' )         ! = [ 6, 10, 17, 20, 27, 30, 34 ]
num  = SD%String_Unique_Number ( d )         ! = 3
cans = SD%String_Unique ( d )                ! = [ "1", "4", "5" ]
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing is needed.

# Left to do

1. add more string functions as needed
