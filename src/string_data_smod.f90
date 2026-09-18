Submodule ( string_data_mod ) string_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
!   Figure 3.5B, pg 80, "Upgrading to Fortran 90", by Cooper Redwine,
!   1995 Springer-Verlag, New York.
!****************************************************************************************************
!
  Module Procedure StrUpCase
!
!****************************************************************************************************
! Local variables
!****************************************************************************************************
!
    Integer(KIND=ikind) :: i, n
!
!****************************************************************************************************
! Copy input string to the output string
!****************************************************************************************************
!
    Output_String = Input_String
!
!****************************************************************************************************
! -- Loop over string elements
! -- Find location of letter in lower case constant string
! -- If current substring is a lower case letter, make it upper case
!****************************************************************************************************
!
    Do i = 1, len(Output_String)
       n = index ( SD%LOWER_CASE, Output_String(i:i) )
       If ( n .ne. 0_ikind ) Then
          Output_String(i:i) = SD%UPPER_CASE(n:n)
       End If
    End Do
!
  End Procedure StrUpCase
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
!   Figure 3.5B, pg 80, "Upgrading to Fortran 90", by Cooper Redwine,
!   1995 Springer-Verlag, New York.
!****************************************************************************************************
!
  Module Procedure StrLowCase
!
!****************************************************************************************************
! Local variables
!****************************************************************************************************
!
    Integer(KIND=ikind) :: i, n
!
!****************************************************************************************************
! Copy input string to output string
!****************************************************************************************************
!
    Output_String = Input_String
!
!****************************************************************************************************
! -- Loop over string elements
! -- Find location of letter in upper case constant string
! -- If current substring is an upper case letter, make it lower case
!****************************************************************************************************
!
    Do i = 1, len(Output_String)
       n = index ( SD%UPPER_CASE, Output_String(i:i) )
       If ( n .ne. 0_ikind ) Then
          Output_String(i:i) = SD%LOWER_CASE(n:n)
       End If
    End Do
!
  End Procedure StrLowCase
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure White_Space
!
!****************************************************************************************************
! Local variables
!****************************************************************************************************
!
    Integer(KIND=ikind)              :: i, n
    Character(LEN=len(Input_String)) :: temp1, temp2
!
    temp1 = ''
    temp2 = ''
!
    n = len_trim(Input_String)
!
    temp1 = Input_string
    Do
       If ( temp1(1:1) .eq. ' ' ) Then
          i = 1
          temp2(i:n-1) = temp1(i+1:n)
          temp2(n:n)   = ' '
          temp1 = temp2
       Else
          Exit
       End If
    End Do
!
b:  Do
       n = len_trim(temp1)
a:     Do i = 1, n
          If ( i .eq. n ) Then
             Exit b
          Else
             If ( temp1(i:i) .eq. ' ' ) Then
                If ( temp1(i+1:i+1) .eq. ' ' ) Then
                   temp2(1:i-1) = temp1(1:i-1)
                   temp2(i:n-1) = temp1(i+1:n)
                   temp2(n:n)   = ' '
                   temp1 = temp2
                   Exit a
                End If
             End If
          End If
       End Do a
    End Do b
!
    If ( Allocated ( Output_String ) ) Then
       Deallocate ( Output_String )
    End If
    Allocate ( Character(LEN=len(Input_String)) :: Output_String )
    Output_String = temp1
!
  End Procedure White_Space
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure adjustc
!
    Integer(KIND=ikind) :: input_len, start
!
    If ( Allocated ( Output_String ) ) Then
       Deallocate ( Output_String )
    End If
    Allocate ( Character(LEN=Display_Size) :: Output_String )
!
    input_len = len_trim(Input_String)
    If ( input_len .ge. Display_Size ) Then
       Output_String = Input_String(1:Display_Size)
    Else
       start = ( Display_Size - input_len + 1_ikind ) / 2_ikind
       Output_String(1                :start          ) = ' '
       Output_String(start            :start+input_len) = Input_String(1:input_len)
       Output_String(start+input_len+1:               ) = ' '
    End If
!
  End Procedure adjustc
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure String_Compare
!
    Logical :: equals
!
    If ( Present(tf) ) Then
       equals = tf
    Else
       equals = .true.
    End If
!
    ans = .false.
    If ( equals ) Then
       If ( SD%StrLowCase(trim(adjustl(P1))) .eq. SD%StrLowCase(trim(adjustl(P2))) ) Then
          ans = .true.
       End If
    Else
       If ( SD%StrLowCase(trim(adjustl(P1))) .ne. SD%StrLowCase(trim(adjustl(P2))) ) Then
          ans = .true.
       End If
    End If
!
  End Procedure String_Compare
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure String_Unique
!
    Integer                                     :: i, j, number, length
    Character(LEN=:), Allocatable, Dimension(:) :: t
    Logical                                     :: Found
!
    If ( Size(strings) .eq. 0 ) Then
!
       length = len ( strings ( lbound(strings,1) ) )
       Allocate ( Character(LEN=length) :: t(0) )
       t = ''
       number = 0
       ustrings = t(0)
!
    Else
!
       length = len ( strings ( lbound(strings,1) ) )
       Allocate ( Character(LEN=length) :: t(1:size(strings)) )
!
       number = 1
       t(number) = strings(1)
!
A:     Do i = 2, size(strings)
          Found = .false.
B:        Do j = 1, number
             If ( SD%String_Compare ( strings(i), t(j) ) ) Then
                Cycle A
             End If
          End Do B
          number = number + 1
          t(number) = strings(i)
       End Do A
!
       ustrings = t(1:number)
!
    End If
!
    Deallocate ( t )
!
  End Procedure String_Unique
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure String_Unique_Number
!
    Integer                                     :: i, j
    Character(LEN=:), Allocatable, Dimension(:) :: t
    Logical                                     :: Found
!
    Allocate ( Character(len(strings(1))) :: t(size(strings)) )
!
    number = 1
    t(number) = strings(1)
A:  Do i = 2, size(strings)
       Found = .false.
B:     Do j = 1, number
          If ( SD%String_Compare ( strings(i), t(j) ) ) Then
             Found = .true.
             Exit B
          End If
       End Do B
       If ( Found ) Then
          Cycle A
       Else
          number = number + 1
          t(number) = strings(i)
       End If
    End Do A
!
    Deallocate ( t )
!
  End Procedure String_Unique_Number
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Count_Character
     Integer(KIND=ikind) :: i
     number = 0
     Do i = 1, len_trim(string)
        If ( string(i:i) .eq. char ) number = number + 1
     End Do
  End Procedure Count_Character
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Character_Index
!
     Integer(KIND=ikind) :: i, cnt, number
!
     number = SD%Count_Character(string,char)
     If ( Allocated ( indexes ) ) Deallocate ( indexes )
     Allocate ( indexes(number) )
!
     cnt = 0
     Do i = 1, len_trim(string)
        If ( string(i:i) .eq. char ) Then
           cnt = cnt + 1
           If ( cnt .gt. number ) Then
              Write ( *, '(a,i7)' ) 'count of the chars: ', number
              Error Stop "Character_Index: The number of chars is greater than the count"
           End If
           indexes(cnt) = i
        End If
     End Do
!
     If ( cnt .ne. number ) Then
        Error Stop "Character_Index: The number of chars is not equal to the count"
     End If
!
  End Procedure Character_Index
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule string_data_smod
