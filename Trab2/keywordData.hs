data Employee =
  Executive String Int Int |
  VicePresident String String Int |
  Manager String String |
  Engineer String Int

-- you can have many constructors for your data type, separated by a vertical bar |

-- If your type has only one constructor, it is not uncommon 
-- to re-use the name of the type as the constructor name:

-- data Employee = Employee String Int