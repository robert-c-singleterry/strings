Module string_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: String_Data
!
  Type String_Data
     Private
     Character(LEN=26) :: LOWER_CASE = 'abcdefghijklmnopqrstuvwxyz'
     Character(LEN=26) :: UPPER_CASE = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  Contains
     Procedure, Public  :: StrUpCase
     Procedure, Public  :: StrLowCase
     Procedure, Public  :: White_Space
     Procedure, Public  :: adjustc
     Procedure, Public  :: String_Compare
     Procedure, Public  :: String_Unique
     Procedure, Public  :: String_Unique_Number
     Procedure, Public  :: Count_Character
     Procedure, Public  :: Character_Index
  End Type String_Data
!
  Interface
!
     Module Function StrUpCase ( SD, Input_string ) Result ( Output_String )
       Implicit None
       Class ( String_Data ), Intent(in) :: SD
       Character(LEN=*),      Intent(in) :: Input_String
       Character(LEN=len(Input_String))  :: Output_String
     End Function StrUpCase
!
     Module Function StrLowCase ( SD, Input_string ) Result ( Output_String )
       Implicit None
       Class ( String_Data ), Intent(in) :: SD
       Character(LEN=*),      Intent(in) :: Input_String
       Character(LEN=len(Input_String))  :: Output_String
     End Function StrLowCase
!
     Module Function White_Space ( SD, Input_string ) Result ( Output_String )
       Implicit None
       Class ( String_Data ), Intent(inout) :: SD
       Character(LEN=*),      Intent(in)    :: Input_String
       Character(LEN=:), Allocatable        :: Output_String
     End Function White_Space
!
     Module Function adjustc ( SD, Input_String, Display_Size ) Result ( Output_String )
       Implicit None
       Class ( String_Data ), Intent(inout) :: SD
       Character(LEN=*),      Intent(in)    :: Input_String
       Integer(KIND=ikind),   Intent(in)    :: Display_Size
       Character(LEN=:), Allocatable        :: Output_String
     End Function adjustc
!
     Module Function String_Compare ( SD, P1, P2, tf ) Result ( ans )
       Implicit None
       Class ( String_Data ), Intent(in) :: SD
       Character(LEN=*),      Intent(in) :: P1, P2
       Logical, Optional,     Intent(in) :: tf
       Logical                           :: ans
     End Function String_Compare
!
     Module Function String_Unique ( SD, strings ) Result ( ustrings )
       Implicit None
       Class ( String_Data ),                       Intent(in) :: SD
       Character(LEN=*),              Dimension(:), Intent(in) :: strings
       Character(LEN=:), Allocatable, Dimension(:)             :: ustrings
     End Function String_Unique
!
     Module Function String_Unique_Number ( SD, strings ) Result ( number )
       Implicit None
       Class ( String_Data ),          Intent(in) :: SD
       Character(LEN=*), Dimension(:), Intent(in) :: strings
       Integer(KIND=ikind)                        :: number
     End Function String_Unique_Number
!
     Module Function Count_Character ( SD, string, char ) Result ( number )
       Implicit None
       Class ( String_Data ), Intent(in) :: SD
       Character(LEN=*),      Intent(in) :: string
       Character(LEN=1),      Intent(in) :: char
       Integer(KIND=ikind)               :: number
     End Function Count_Character
!
     Module Function Character_Index ( SD, string, char ) Result ( indexes )
       Implicit None
       Class ( String_Data ),              Intent(in) :: SD
       Character(LEN=*),                   Intent(in) :: string
       Character(LEN=1),                   Intent(in) :: char
       Integer(KIND=ikind), Allocatable, Dimension(:) :: indexes
     End Function Character_Index
!
  End Interface
!
End Module string_data_mod
