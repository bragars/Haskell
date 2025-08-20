-- https://mmhaskell.com/liftoff/data-types
data Task1 = BasicTask1 String Int
-- And just like that, we can now start making Task objects! For instance, let's define a couple basic tasks as expressions within our module:

assignment1 :: Task1
assignment1 = BasicTask1 "Do assignment 1" 60

laundry1 :: Task1
laundry1 = BasicTask1 "Do Laundry" 45
-- We could also load up our code in the interpreter to check that it still compiles and makes sense:

-- >> :l MyData.hs
-- >> :t assignment1
-- assignment1 :: Task1
-- >> :t laundry1 
-- laundry1 :: Task
-- Notice that the type of our expression is Task1 even though we construct the objects using the BasicTask1constructor. Now in Java, we can have many constructors for the same type. We can also do this in Haskell but it looks a little different. Let's define another type for the different locations where we can perform a task. We could perform a Task at school, the office, or at home. We'll represent this by creating a constructor for each of these. We separate the constructors using the vertical bar |:

data Location =
  School |
  Office |
  Home
-- In this case, each of the constructors is a simple marker that has no parameters or data stored within it. This is an example of an "Enum" type. We can technically make different types of expressions representing each of these:

schoolLocation :: Location
schoolLocation = School

officeLocation :: Location
officeLocation = Office

homeLocation :: Location
homeLocation = Home
-- But these expressions aren't any more useful than using the constructors themselves.

-- Now that we have a couple different types, we can actually have one of our types contain the other! We'll add a new constructor to our task type. It will represent a more complicated task that also lists a location:

data Task1 =
  BasicTask1 String Int |
  ComplexTask1 String Int Location
...

complexTask :: Task1
complexTask = ComplexTask1 "Write Memo" 30 Office
-- So this is very different from constructors in other language. We can actually have different fields for different representations of our type. We can wrap completely different data depending on the constructor we use. This is awesome and gives us a lot of flexibility that other languages struggle to give us.

-- Parameterized Types
-- Another cool thing we can do with our type definitions is to use type parameters. This means that one or more of the fields actually depends on a type that the person writing the code gets to select. Let's suppose we have a type that has a few basic constructors for different amounts of time. This would restrict our description of the time for the sake of simplicity.

data TaskLength =
  QuarterHour |
  HalfHour |
  ThreeQuarterHour |
  Hour |
  HourAndHalf |
  TwoHours |
  ThreeHours
-- Now we might want to describe a task where the length of the task is an Int. But we might also want a task to be able to use this new task length type. Let's make a second version our our Task type that can use either type for the length. We can do this by parameterizing the type like so:

data Task2 a =
  BasicTask2 String a |
  ComplexTask2 String a Location
-- The type a is now a mystery type that we can fill in as we please. But now whenever we list the Task2 type in a type signature, we have to fill in the proper definition:

assignment2 :: Task2 Int
assignment2 = BasicTask2 "Do assignment 2" 60

assignment2' :: Task2 TaskLength
assignment2' = BasicTask2 "Do assignment 2" Hour

laundry2 :: Task2 Int
laundry2 = BasicTask2 "Do Laundry" 45

laundry2' :: Task2 TaskLength
laundry2' = BasicTask "Do Laundry" ThreeQuarterHour

complexTask2 :: Task2 TaskLength
complexTask2 = ComplexTask2 "Write Memo" HalfHour Office
-- We have to be careful though, since this can restrict our ability to do certain things. For instance, we cannot create a list that contains both assignment2 and complexTask2. This is because the two expressions now have different types!

-- THIS WILL CAUSE A COMPILER ERROR
badTaskList :: [Task2 a]
badTaskList = [assignment2, complexTask2]
