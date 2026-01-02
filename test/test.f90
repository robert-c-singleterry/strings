Program test
!
  Use kind_parameters_mod
  Use string_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)               :: i
  Integer(KIND=ikind), Allocatable, Dimension(:) :: ians
!
  Character(LEN=64)                 :: a = "QWERTY"
  Character(LEN=64)                 :: b = "qwerty"
  Character(LEN=64)                 :: c = "   This  is a    test   "
  Character(LEN=64)                 :: dd = "Count:the:number:of:colons:in:the:string"
!
  Character(LEN=24),   Allocatable, Dimension(:) :: cans
!
  Character(LEN=24),   Dimension(5) :: d = [ "1", "2", "3", "4", "5" ]
  Character(LEN=24),   Dimension(5) :: e = [ "1", "2", "3", "4", "5" ]
  Integer(KIND=ikind)               :: de = 5
!
  Character(LEN=24),   Dimension(5) :: f = [ "1", "1", "1", "4", "5" ]
  Character(LEN=24),   Dimension(3) :: g = [ "1", "4", "5" ]
  Integer(KIND=ikind)               :: fg = 3
!
  Integer(KIND=ikind)               :: cc = 7
  Integer(Kind=ikind), Dimension(7) :: cd = [ 6, 10, 17, 20, 27, 30, 34 ]
!
  Type ( String_Data )              :: SD
!
  If ( a .ne. SD%StrUpCase (b)                         ) Error Stop "Upper case string failed"
  If ( b .ne. SD%StrLowCase(a)                         ) Error Stop "Lower case string failed"
!
  If ( .not. SD%String_Compare ( a, b          )       ) Error Stop "First String compare test failed"
  If ( .not. SD%String_Compare ( a, b, .true.  )       ) Error Stop "Second String compare test failed"
  If (       SD%String_Compare ( a, b, .false. )       ) Error Stop "Third String compare test failed"
!
  If ( SD%White_Space(c) .ne. "This is a test"         ) Error Stop "White Space failed"
!
  If ( SD%String_Unique_Number(d) .ne. de              ) Error Stop "First unique number failed"
  cans = SD%String_Unique(d)
  Do i = 1, SD%String_Unique_Number(d)
     If ( SD%String_Compare ( cans(i), e(i), .false. ) ) Error Stop "First unique string failed"
  End Do
  Deallocate ( cans )
!
  If ( SD%String_Unique_Number(f) .ne. fg              ) Error Stop "Second unique number failed"
  cans = SD%String_Unique(f)
  Do i = 1, SD%String_Unique_Number(f)
     If ( SD%String_Compare ( cans(i), g(i), .false. ) ) Error Stop "Second unique string failed"
  End Do
  Deallocate ( cans )
!
  If ( SD%Count_Character(dd,':') .ne. cc              ) Error Stop "Count_Character failed"
  ians = SD%Character_Index(dd,':')
  Do i = 1, SD%Count_Character(dd,':')
     If ( ians(i) .ne. cd(i)                           ) Error Stop "Character_Index failed"
  End Do
!
  Print *, "Test passed."
!
End Program test
