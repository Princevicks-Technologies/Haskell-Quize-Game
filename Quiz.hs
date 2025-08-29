-- Save as Quiz.hs
-- GHCI-ready Haskell Quiz

import Control.Monad (forM_)
import System.IO (hFlush, stdout)

-- Define Question type
data Question = Question
  { qText   :: String
  , qOpts   :: [String]
  , qAns    :: Int
  }

-- Chapter 1 questions
chapter1 :: [Question]
chapter1 =
  [ Question "Haskell is a ____ language?" ["Functional", "Imperative", "Object-Oriented", "Procedural"] 1
  , Question "What is GHC in Haskell?" ["Global Haskell Compiler", "Glasgow Haskell Compiler", "General Haskell Code", "GNU Haskell Compiler"] 2
  , Question "Who is the principal designer of Haskell?" ["Simon Peyton Jones", "John Hughes", "Paul Hudak", "All of the above"] 4
  , Question "Functional programming languages emphasize ____?" ["Functions as first-class citizens", "Procedures", "Classes", "Mutable state"] 1
  , Question "Which of the following is a key feature of functional programming?" ["Mutable variables", "Immutability", "Loops", "Goto statements"] 2
  , Question "Function composition in Haskell uses which operator?" ["++", ".", ">>=", "<*>"] 2
  , Question "What does function composition allow you to do?" ["Combine multiple functions into one", "Create loops", "Define new types", "Handle IO"] 1
  , Question "Explicit effects in Haskell are handled using ____?" ["Monads", "Loops", "Mutable state", "Goto"] 1
  , Question "Why is Haskell considered a pure language?" ["It separates side effects from pure computation", "It allows mutable variables", "It has classes", "It uses loops"] 1
  , Question "Which of these is a valid Haskell comment?" ["-- This is a comment", "/* comment */", "# comment", "// comment"] 1
  , Question "What is the correct way to define a function in Haskell?" ["f x = x + 1", "def f(x): return x+1", "function f(x) { return x+1 }", "f := x + 1"] 1
  , Question "In Haskell, the type system is ____?" ["Strong and static", "Weak and dynamic", "Weak and static", "Strong and dynamic"] 1
  , Question "What is the type of `42` in Haskell?" ["Int", "Integer", "Float", "Double"] 1
  , Question "What does it mean that Haskell is lazy?" ["Expressions are evaluated only when needed", "All expressions are evaluated immediately", "Functions cannot return values", "Variables cannot be reassigned"] 1
  , Question "Which of the following is a consequence of Haskell's laziness?" ["Infinite lists are possible", "Variables are mutable", "Side effects occur immediately", "Loops are required"] 1
  , Question "Indentation in Haskell is used to ____?" ["Structure code", "Add comments", "Define types", "Create variables"] 1
  , Question "Which keyword starts a block of code in Haskell?" ["let", "do", "where", "if"] 2
  , Question "Which of the following is NOT a Haskell basic syntax rule?" ["Use of `=` for definitions", "Indentation matters", "Curly braces are mandatory", "Functions can be defined without type annotations"] 3
  ]

-- Chapter 2 questions
chapter2 :: [Question]
chapter2 =
  [ Question "In Haskell, types help catch errors ____?" ["At runtime", "At compile time", "Only in IO", "Never"] 2
  , Question "Which of these is a type in Haskell?" ["Int", "Integer", "Float", "All of the above"] 4
  , Question "What type would the value `True` have?" ["Bool", "Int", "String", "Char"] 1
  , Question "What is the type signature of a function that adds two integers?" ["add :: Int -> Int -> Int", "add :: Int -> Int", "add :: Int", "add :: Int -> Bool"] 1
  , Question "In a function signature, `->` means ____?" ["Function maps input to output", "Logical AND", "List separator", "Assignment"] 1
  , Question "Which keyword is used to declare a type signature in Haskell?" ["::", "->", "=", "|"] 1
  , Question "What is the result of `succ 5`?" ["4", "5", "6", "Error"] 3
  , Question "Which function combines two lists into one list of pairs?" ["zip", "map", "foldr", "filter"] 1
  , Question "What does the `id` function do?" ["Returns its argument unchanged", "Returns 0", "Inverts a value", "Creates a list"] 1
  , Question "Variables in Haskell are ____?" ["Mutable", "Immutable", "Dynamic", "Optional"] 2
  , Question "Once a variable is bound to a value, it ____?" ["Can be reassigned", "Cannot be reassigned", "Can be partially reassigned", "Must be deleted"] 2
  , Question "Which of the following is a valid Haskell variable name?" ["myVar", "_temp", "x1", "All of the above"] 4
  , Question "Which of these is an infix function in Haskell?" ["+", "not", "succ", "id"] 1
  , Question "How do you use a normal function as infix?" ["Surround with backticks", "Use parentheses", "Use brackets", "Use quotes"] 1
  , Question "How do you use an operator as a prefix function?" ["Surround with parentheses", "Backticks", "Curly braces", "Brackets"] 1
  , Question "Which of the following is NOT a common Haskell data type?" ["Bool", "Int", "String", "Var"] 4
  , Question "What type is `[1,2,3]`?" ["List of Int", "List of Integer", "List of Float", "List of Bool"] 1
  , Question "Which of these types can hold decimal numbers?" ["Int", "Integer", "Float", "Bool"] 3
  , Question "A function that works for any type is called ____?" ["Monomorphic", "Polymorphic", "Mutable", "Lazy"] 2
  , Question "What is the type of `length` function?" ["[a] -> Int", "Int -> Int", "a -> a", "Bool -> Int"] 1
  , Question "Type variables in Haskell are usually represented by ____?" ["a, b, c", "x, y, z", "i, j, k", "1, 2, 3"] 1
  ]

chapter3 :: [Question]
chapter3 =
  [ -- If-then-else expressions
    Question "Which of the following is a valid if-then-else expression in Haskell?" 
      ["if x > 0 then 'Positive' else 'Negative'", "if x > 0 { 'Positive' } else { 'Negative' }", "if (x > 0) 'Positive' else 'Negative'", "if x > 0: 'Positive' else: 'Negative'"] 1
  , Question "In Haskell, every if expression must have ____?" ["An else clause", "A then clause only", "A case clause", "Nothing"] 1
  , Question "What type does an if-then-else expression return?" ["The type of the then and else branches", "Always Bool", "Always Int", "Always String"] 1

    -- Guards
  , Question "What is the purpose of guards in Haskell?" ["To provide multiple conditional branches for a function", "To define a type", "To create a loop", "To declare a variable"] 1
  , Question "Which symbol is used to start a guard?" ["|", "->", "=", "where"] 1
  , Question "How do guards differ from if-then-else?" ["Guards are cleaner for multiple conditions", "Guards are only for Bool", "Guards cannot return values", "Guards are slower"] 1

    -- let expressions
  , Question "What does a `let` expression do in Haskell?" ["Binds variables locally", "Defines global functions", "Creates loops", "Starts a conditional"] 1
  , Question "Which of the following is the correct syntax for a let expression?" ["let x = 5 in x + 3", "let x = 5; x + 3", "let x = 5 then x + 3", "let x = 5 x + 3"] 1
  , Question "Where are variables defined in a let expression accessible?" ["Only in the 'in' part", "Globally", "Only in where", "Anywhere"] 1

    -- where
  , Question "What does the `where` keyword do in Haskell?" ["Defines local bindings at the end of a function", "Starts a loop", "Declares a type", "Creates an if statement"] 1
  , Question "Where are variables defined using `where` accessible?" ["In the function body above the where", "Only inside where", "Globally", "In other modules"] 1
  , Question "Which is true about `let` vs `where`?" ["let is an expression; where is a clause", "where is an expression; let is a clause", "Both are statements", "Both are loops"] 1

    -- Choosing let or where
  , Question "When should you prefer `let` over `where`?" ["When you need a local binding in an expression", "When defining global functions", "For loops", "For pattern matching"] 1
  , Question "When should you prefer `where` over `let`?" ["When defining helper variables for readability in a function", "For loops", "When binding inside an expression", "For type declarations"] 1
  , Question "Which of these can `where` define?" ["Functions and variables local to a function", "Only global functions", "Only constants", "Loops"] 1
  , Question "Can `let` be used inside a do block?" ["Yes", "No", "Only for types", "Only with lists"] 1
  , Question "Is `where` syntactically allowed inside expressions?" ["No, it's part of function definitions", "Yes, anywhere", "Yes, but only for numbers", "Only in let"] 1
  , Question "Which keyword makes code more readable when multiple conditions are checked?" ["where", "let", "if", "case"] 1
  , Question "Can you use multiple bindings in a single let or where?" ["Yes, separate them with semicolons or newlines", "No, only one", "Yes, but only in where", "Yes, but only in let"] 1
  , Question "Which of the following is preferred for small inline calculations?" ["let", "where", "guards", "if-then-else"] 1
  ]

chapter4 :: [Question]
chapter4 =
  [ -- Pattern matching in functions
    Question "What is pattern matching used for in Haskell functions?" 
      ["To destructure and match input values", "To create loops", "To define types", "To handle IO"] 1
  , Question "Which of the following is a valid pattern match in a function?" 
      ["f (x:xs) = x + sum xs", "f x + xs = x + xs", "f x:xs = x + xs", "f x;xs = x + xs"] 1

    -- Catch-all patterns
  , Question "What symbol is used for a catch-all pattern?" ["_", "x", "*", "&"] 1
  , Question "Why use a catch-all pattern?" ["To handle any remaining cases not explicitly matched", "To terminate a loop", "To declare types", "To define global variables"] 1
  , Question "Where should catch-all patterns usually appear?" ["At the end of pattern matches", "At the beginning", "In the middle", "Anywhere"] 1

    -- Closer look at lists
  , Question "Which of these is a valid Haskell list?" ["[1,2,3]", "1,2,3", "(1,2,3)", "{1,2,3}"] 1
  , Question "How do you prepend an element to a list?" ["x:xs", "x++xs", "x*xs", "x&xs"] 1
  , Question "Which function returns the first element of a list?" ["head", "tail", "fst", "snd"] 1

    -- Pattern matching
  , Question "Pattern matching can be used on which of these?" ["Lists, tuples, and data types", "Only numbers", "Only strings", "Only functions"] 1
  , Question "What happens if a function has incomplete pattern matches?" ["Runtime error if unmatched value occurs", "Compile error", "It returns Nothing", "It skips unmatched cases"] 1

    -- Lists
  , Question "Which function returns all elements of a list except the first?" ["tail", "head", "init", "last"] 1
  , Question "What is `[1..5]` in Haskell?" ["A list from 1 to 5", "An infinite list", "A tuple", "A function"] 1
  , Question "Which operator concatenates two lists?" ["++", ":", "*", "&"] 1

    -- Tuples
  , Question "How do you define a tuple with two elements?" ["(1, 'a')", "[1, 'a']", "{1, 'a'}", "(1: 'a')"] 1
  , Question "Which function returns the first element of a tuple?" ["fst", "snd", "head", "tail"] 1
  , Question "Can tuples contain elements of different types?" ["Yes", "No", "Only numbers", "Only strings"] 1

    -- Case expressions
  , Question "What is the purpose of a case expression?" ["To choose a result based on value patterns", "To define types", "To create loops", "To bind variables"] 1
  , Question "Which keyword starts a case expression?" ["case", "let", "where", "if"] 1
  , Question "How do you end a case alternative?" ["with ->", "with ;", "with :", "with ="] 1

    -- Declaration style VS Expression style
  , Question "Which style uses equations and pattern matching for function definitions?" ["Declaration style", "Expression style", "Both", "Neither"] 1
  , Question "Which style is typically used inside expressions like let or lambda?" ["Expression style", "Declaration style", "Both", "Neither"] 1
  , Question "Which is true about expression style?" ["It returns a value and can be nested inside other expressions", "It declares global functions", "It cannot use patterns", "It must end with ;"] 1
  ]


chapter5 :: [Question]
chapter5 =
  [ -- Higher-order functions
    Question "What is a higher-order function in Haskell?" 
      ["A function that takes other functions as arguments or returns a function", "A function that only returns numbers", "A function without parameters", "A function that loops"] 1
  , Question "Which of these is a higher-order function?" ["map", "sum", "head", "tail"] 1
  , Question "Can higher-order functions return other functions?" ["Yes", "No", "Only in monads", "Only with lists"] 1

    -- filter
  , Question "What does the `filter` function do?" ["Selects elements of a list that satisfy a predicate", "Maps a function over a list", "Combines two lists", "Returns the first element of a list"] 1
  , Question "Which of these is the correct use of filter?" ["filter (>3) [1,2,3,4,5]", "filter [1,2,3] (>3)", "filter (>3)", "filter x y"] 1

    -- any
  , Question "What does the `any` function do?" ["Returns True if any element satisfies a predicate", "Returns True if all elements satisfy a predicate", "Returns the sum", "Returns the first element"] 1
  , Question "Which is a correct example of any?" ["any even [1,3,4,5]", "any [1,2,3] even", "any even", "any [1,2,3]"] 1

    -- Lambda functions
  , Question "What is a lambda function in Haskell?" ["An anonymous function defined with \\", "A recursive function", "A function with no arguments", "A global function"] 1
  , Question "Which is a valid lambda function?" ["\\x -> x + 1", "\\x + 1", "lambda x: x+1", "x => x+1"] 1
  , Question "Lambda functions are often used with ____?" ["map and filter", "if-then-else", "case", "where"] 1

    -- Precedence and associativity
  , Question "What does operator precedence determine?" ["Which operations are performed first", "The type of a variable", "How functions are named", "The length of a list"] 1
  , Question "Which symbol controls associativity?" ["infixl, infixr, infix", "let, where", "if, then, else", "map, filter"] 1

    -- Curried functions
  , Question "What is a curried function?" ["A function that takes multiple arguments one at a time", "A function with no arguments", "A function returning a list", "A recursive function"] 1
  , Question "Which is a correct type for a curried function?" ["Int -> Int -> Int", "(Int, Int) -> Int", "Int -> (Int -> Int)", "Int, Int -> Int"] 1
  ]

-- Chapter 6 questions
chapter6 :: [Question]
chapter6 =
  [ Question "Why is recursion important in Haskell?" 
      ["It replaces loops", "It causes side effects", "It modifies variables", "It slows programs"] 1
  , Question "Thinking recursively involves ____?" 
      ["Breaking a problem into smaller instances", "Using mutable variables", "Writing loops only", "Avoiding functions"] 1
  , Question "What does the `sum` function do?" 
      ["Adds all elements of a list", "Multiplies elements", "Reverses a list", "Filters elements"] 1
  , Question "What does the `product` function do?" 
      ["Multiplies all elements of a list", "Adds elements", "Calculates factorial", "Finds maximum"] 1
  , Question "Which is a necessary step to create a recursive function?" 
      ["Define a base case", "Use mutable variables", "Avoid pattern matching", "Call foldr"] 1
  , Question "Which of the following is an example of recursion?" 
      ["factorial n = if n==0 then 1 else n * factorial (n-1)", "x = x + 1", "map (+1) xs", "sum xs"] 1
  , Question "What does `and [True, False, True]` return?" 
      ["False", "True", "Error", "[True, False]"] 1
  , Question "What is the type of the `length` function?" 
      ["[a] -> Int", "Int -> Int", "a -> a", "Bool -> Int"] 1
  , Question "What does `reverse [1,2,3]` return?" 
      ["[3,2,1]", "[1,2,3]", "[1]", "Error"] 1
  , Question "What does `drop 2 [1,2,3,4]` return?" 
      ["[3,4]", "[1,2]", "[2,3,4]", "[1,2,3,4]"] 1
  , Question "What does `take 3 [1,2,3,4,5]` return?" 
      ["[1,2,3]", "[3,4,5]", "[1,2]", "[1,2,3,4,5]"] 1
  , Question "How does `map` work in Haskell?" 
      ["Applies a function to each element of a list", "Adds elements of a list", "Filters a list", "Reverses a list"] 1
  , Question "What does `filter even [1,2,3,4]` return?" 
      ["[2,4]", "[1,3]", "[1,2,3,4]", "[]"] 1
  , Question "What is the purpose of the `foldr` pattern?" 
      ["Reduce a list from the right", "Reverse a list", "Add elements", "Filter a list"] 1
  , Question "How does `foldl` differ from `foldr`?" 
      ["foldl reduces from left, foldr from right", "foldl filters, foldr maps", "foldl reverses, foldr sums", "No difference"] 1
  , Question "What is the result of `foldl (+) 0 [1,2,3]`?" 
      ["6", "0", "123", "Error"] 1
  , Question "Why use `foldl'` instead of `foldl`?" 
      ["To avoid stack overflow with large lists", "To make code shorter", "To reverse a list", "To sum lists faster"] 1
  , Question "When should `foldr` be used?" 
      ["When the function is right-associative or lazy", "Always", "Never", "Only for numbers"] 1
  , Question "When should `foldl` be used?" 
      ["For left-associative functions on small lists", "Always", "Only with strings", "Never"] 1
  , Question "When should `foldl'` be preferred?" 
      ["When processing large lists strictly", "Always", "Never", "Only with empty lists"] 1
  ]

-- Chapter 7 questions
chapter7 :: [Question]
chapter7 =
  [ Question "Why are type classes considered awesome in Haskell?" 
      ["They allow polymorphism and overloading", "They enforce mutability", "They replace recursion", "They simplify lists"] 1
  , Question "What is a type class in Haskell?" 
      ["A set of types that share certain operations", "A function with multiple arguments", "A list of values", "A recursive type"] 1
  , Question "Which of these is a common Haskell type class?" 
      ["Eq", "Int", "List", "Bool"] 1
  , Question "What does the `Eq` type class provide?" 
      ["Equality testing", "Ordering", "Arithmetic operations", "String conversion"] 1
  , Question "What does the `Ord` type class provide?" 
      ["Comparison operations (<, >, <=, >=)", "Arithmetic", "Equality only", "Input/output"] 1
  , Question "Which type class handles numeric operations?" 
      ["Num", "Eq", "Show", "Read"] 1
  , Question "Which type class represents integral numbers?" 
      ["Integral", "Floating", "Num", "Ord"] 1
  , Question "Which type class represents fractional numbers?" 
      ["Floating", "Integral", "Eq", "Read"] 1
  , Question "What is the purpose of the `Read` type class?" 
      ["Parse values from strings", "Display values", "Compare numbers", "Perform arithmetic"] 1
  , Question "What is the purpose of the `Show` type class?" 
      ["Convert values to strings", "Parse strings", "Add numbers", "Compare elements"] 1
  , Question "What is meant by the most general valid type?" 
      ["A type signature that works for any compatible type", "A type with no operations", "A numeric type only", "A boolean type only"] 1
  , Question "What is an example of multiple constraints in a type signature?" 
      ["(Eq a, Ord a) => a -> a -> Bool", "Int -> Int", "[a] -> a", "Num a => a"] 1
  , Question "Which of these functions requires `Eq`?" 
      ["(==)", "(+)", "read", "show"] 1
  , Question "Which of these functions requires `Ord`?" 
      ["compare", "(==)", "show", "read"] 1
  , Question "Which type class is used for addition (+) and multiplication (*)?" 
      ["Num", "Eq", "Ord", "Read"] 1
  , Question "Which type class is used for division of floating-point numbers?" 
      ["Floating", "Integral", "Num", "Eq"] 1
  , Question "Which type class allows a value to be printed as a string?" 
      ["Show", "Read", "Eq", "Ord"] 1
  , Question "Which type class allows a string to be parsed into a value?" 
      ["Read", "Show", "Eq", "Ord"] 1
  , Question "What does a type signature with multiple constraints express?" 
      ["The function requires types that satisfy all listed type classes", "The function is polymorphic", "The function is recursive", "The function works with numbers only"] 1
  , Question "Which of these is a correct example of multiple constraints?" 
      ["(Eq a, Num a) => a -> a -> Bool", "(Int, Int) -> Int", "[a] -> [a]", "a -> a"] 1
  ]

-- Chapter 8 questions
chapter8 :: [Question]
chapter8 =
  [ Question "What is a type synonym in Haskell?" 
      ["An alias for an existing type", "A new numeric type", "A recursive function", "A mutable variable"] 1
  , Question "How do you define a type synonym?" 
      ["type Name = ExistingType", "data Name = ExistingType", "let Name = ExistingType", "newtype Name = ExistingType"] 1
  , Question "Why use type synonyms?" 
      ["To improve code readability and clarity", "To allow mutable variables", "To create recursion", "To change types at runtime"] 1
  , Question "What is a new type in Haskell?" 
      ["A distinct type created with `data` or `newtype`", "An alias for an existing type", "A built-in type", "A type class"] 1
  , Question "How do you create a new type with `data`?" 
      ["data TypeName = Constructor Type", "type TypeName = Type", "let TypeName = Type", "newtype TypeName = Type"] 1
  , Question "Why create new types instead of using existing ones?" 
      ["To ensure type safety and clarity", "To improve performance", "To allow mutable values", "To avoid recursion"] 1
  , Question "How do you use a type after defining it?" 
      ["By referring to it in type signatures", "By calling `use`", "By converting it to Int", "By printing it directly"] 1
  , Question "What are value parameters in types?" 
      ["Parameters that carry values inside types", "Mutable variables", "Recursive functions", "Type synonyms"] 1
  , Question "How does record syntax help in Haskell?" 
      ["Provides named fields for easy access", "Makes types mutable", "Reverses lists", "Adds arithmetic operations"] 1
  , Question "Which of these is an example of type synonym?" 
      ["type StringList = [String]", "data Person = Name String", "newtype Age = Int", "length xs"] 1
  , Question "Which of these is an example of a new type with `data`?" 
      ["data Person = Person String Int", "type Person = (String, Int)", "newtype Age = Int", "map (+1) xs"] 1
  , Question "Which of these is an example of a type with record syntax?" 
      ["data Person = Person { name :: String, age :: Int }", "type Person = (String, Int)", "newtype Age = Int", "factorial n = ..."] 1
  , Question "What is the advantage of record syntax?" 
      ["Access fields by name instead of position", "Faster computation", "Automatic recursion", "Immutable lists"] 1
  , Question "What keyword is used to define a new type that is distinct but wraps an existing type?" 
      ["newtype", "data", "type", "let"] 1
  , Question "Can type synonyms have type parameters?" 
      ["Yes, e.g., type Pair a = (a,a)", "No, only new types can", "No, only data types can", "Yes, but only for numbers"] 1
  , Question "Can new types created with `data` have multiple constructors?" 
      ["Yes, e.g., data Shape = Circle Float | Square Float", "No, only one constructor", "Yes, but only with type synonyms", "No, only records"] 1
  , Question "How do you access a value from a record?" 
      ["Use the field name, e.g., name person", "Use indexing, e.g., person[0]", "Use pattern matching only", "Use foldr"] 1
  , Question "Can records be nested inside other records?" 
      ["Yes, e.g., data Person = Person { name :: String, address :: Address }", "No, only primitive fields", "Yes, but only with type synonyms", "No, only with lists"] 1
  , Question "Why are value parameters useful in types?" 
      ["They allow types to be more flexible and generic", "They allow mutable state", "They enforce recursion", "They make arithmetic faster"] 1
  , Question "Which of these is a correct combination of new type and record syntax?" 
      ["data Employee = Employee { empName :: String, empId :: Int }", "type Employee = String", "newtype Employee = String", "length xs"] 1
  ]

-- Chapter 9 questions
chapter9 :: [Question]
chapter9 =
  [ Question "What does it mean to parameterize a type?" 
      ["Make a type generic over other types", "Fix it to Int", "Only use it for recursion", "Convert it to a list"] 1
  , Question "How do you parameterize a type synonym?" 
      ["type Pair a = (a, a)", "type Pair = (Int, Int)", "data Pair a = Pair a a", "newtype Pair = Int"] 1
  , Question "How do you parameterize a data type?" 
      ["data Maybe a = Nothing | Just a", "data Maybe = Nothing | Just Int", "type Maybe a = (a, a)", "newtype Maybe = Int"] 1
  , Question "What is a recursive data type?" 
      ["A type that refers to itself in its definition", "A type synonym", "A numeric type", "A record with one field"] 1
  , Question "Which of these is an example of a recursive list?" 
      ["data List a = Empty | Cons a (List a)", "type List a = [a]", "newtype List = Int", "length xs"] 1
  , Question "What is 'Tweet me a river' in Haskell terms?" 
      ["An example of a recursive data structure (like a linked list of tweets)", "A type synonym", "A numeric function", "A fold operation"] 1
  , Question "What is a sequence of nodes?" 
      ["A linked list or similar recursive structure", "A numeric list", "A type synonym", "A foldr pattern"] 1
  , Question "What is a tree of nodes?" 
      ["A recursive data structure with branching nodes", "A type synonym", "A numeric sequence", "A string list"] 1
  , Question "Which of these is a simple tree definition?" 
      ["data Tree a = Leaf | Node a (Tree a) (Tree a)", "type Tree a = [a]", "newtype Tree = Int", "length xs"] 1
  , Question "What are 'kinds' in Haskell?" 
      ["Types of types", "Type synonyms", "Data constructors", "Values"] 1
  , Question "What kind does a parameterized type have?" 
      ["* -> *", "*", "Int", "a -> a"] 1
  , Question "What is the purpose of the `newtype` keyword?" 
      ["Create a distinct type with one constructor and one field", "Define a type synonym", "Create recursion", "Parameterize a type"] 1
  , Question "Which of these is a correct use of `newtype`?" 
      ["newtype Age = Age Int", "newtype Age = Int", "newtype Age a = Age a", "data Age = Age Int"] 1
  , Question "Why use parameterized types?" 
      ["To write generic, reusable code", "To avoid recursion", "To create type synonyms", "To use foldr"] 1
  , Question "Can recursive data types be parameterized?" 
      ["Yes, e.g., data List a = Empty | Cons a (List a)", "No, only type synonyms can", "No, only trees can", "Yes, but only with numbers"] 1
  , Question "Which of these is an example of a parameterized type synonym?" 
      ["type Pair a = (a, a)", "type Pair = (Int, Int)", "data Pair = Pair Int Int", "newtype Pair = Int"] 1
  , Question "Which of these is an example of a parameterized recursive data type?" 
      ["data Tree a = Leaf | Node a (Tree a) (Tree a)", "type Tree = [Int]", "newtype Tree = Int", "length xs"] 1
  , Question "What is the main advantage of parameterized types?" 
      ["Code generality and type safety", "Faster computation", "Simpler recursion", "Mutable values"] 1
  , Question "What does `Cons a (List a)` represent in a recursive list?" 
      ["An element a followed by the rest of the list", "Only the first element", "A type synonym", "A foldr operation"] 1
  , Question "Which keyword allows creating a new type that is distinct but wraps an existing type?" 
      ["newtype", "data", "type", "let"] 1
  ]

-- Chapter 10 questions
chapter10 :: [Question]
chapter10 =
  [ Question "What is overloading in Haskell?" 
      ["Giving the same function name different behavior for different types", "Creating multiple variables", "Using recursion repeatedly", "Adding numbers"] 1
  , Question "What are the basic steps to create a type class and instances?" 
      ["Define the type class, then create instances for types", "Use recursion, then fold", "Define data types only", "Use type synonyms"] 1
  , Question "What is the `Eq` type class used for?" 
      ["Testing equality of values", "Performing arithmetic", "Ordering elements", "Converting values to strings"] 1
  , Question "How do you define a custom type class?" 
      ["class MyClass a where ...", "data MyClass = ...", "type MyClass = ...", "newtype MyClass = ..."] 1
  , Question "How do you define an instance of a type class for a type?" 
      ["instance MyClass TypeName where ...", "class TypeName = ...", "type TypeName = ...", "newtype TypeName = ..."] 1
  , Question "What does defining multiple instances allow?" 
      ["The type class functions to work for many different types", "Recursion to happen automatically", "Faster computation", "Avoid using type synonyms"] 1
  , Question "What is mutual recursion in a type class context?" 
      ["Two or more functions calling each other within type class instances", "Recursive lists only", "Parameterizing types", "Deriving automatically"] 1
  , Question "What does MCD stand for in mutual recursion examples?" 
      ["Maximum Common Divisor", "Minimum Common Difference", "Mutually Called Data", "Most Common Data"] 1
  , Question "How do you define an instance for a parameterized type?" 
      ["instance Eq a => Eq (Maybe a) where ...", "instance Eq Maybe where ...", "type Eq a = ...", "newtype Eq a = ..."] 1
  , Question "What is the `WeAccept` type class example for?" 
      ["Demonstrating constraints on type classes", "Defining recursive lists", "Creating type synonyms", "Numeric operations"] 1
  , Question "What is the `Container` type class example for?" 
      ["Abstracting over data structures like lists or trees", "Defining numeric operations", "Comparing values", "Reading strings"] 1
  , Question "What does the `Ord` type class provide?" 
      ["Comparison operations (<, >, <=, >=)", "Equality only", "Arithmetic", "String conversion"] 1
  , Question "What does subclassing in type classes mean?" 
      ["A type class depends on another type class", "A type inherits a data type", "Recursion within a type class", "Parameterizing a type synonym"] 1
  , Question "What is the `deriving` keyword used for?" 
      ["Automatically generate instances for common type classes", "Define recursion", "Parameterize types", "Overload functions"] 1
  , Question "Which of these is a correct deriving example?" 
      ["data Color = Red | Green | Blue deriving (Eq, Show)", "type Color = String deriving (Eq)", "newtype Color = String deriving (Ord)", "length xs deriving (Eq)"] 1
  , Question "Why can `deriving` go wrong?" 
      ["Some types cannot automatically satisfy all type class requirements", "It causes recursion errors", "It slows down computation", "It converts types incorrectly"] 1
  , Question "Can you define a custom `Eq` instance instead of using `deriving`?" 
      ["Yes, by manually implementing `==` for the type", "No, `deriving` is mandatory", "Only for numbers", "Only for lists"] 1
  , Question "Can you define multiple instances for the same type class?" 
      ["Yes, but each instance must be for a distinct type", "No, only one instance per type class", "Yes, without restrictions", "Only for parameterized types"] 1
  , Question "Which of these demonstrates subclassing with `Ord` and `Eq`?" 
      ["class Eq a => Ord a where ...", "class Ord a => Eq a where ...", "type Ord a = Eq a", "newtype Ord a = Eq a"] 1
  , Question "Why is overloading useful in Haskell?" 
      ["It allows functions to work with multiple types seamlessly", "It enforces recursion", "It speeds up list processing", "It avoids type signatures"] 1
  ]

-- Combine chapters
allQuestions :: [Question]
allQuestions = chapter1 ++ chapter2

-- Function to run the quiz
runQuiz :: [Question] -> IO ()
runQuiz qs = do
    putStrLn "=== Welcome to the Haskell Quiz ==="
    score <- go qs 0 1
    putStrLn $ "\nYour final score: " ++ show score ++ " / " ++ show (length qs)
  where
    go [] score _ = return score
    go (Question text opts ans : rest) score qNum = do
        putStrLn $ "\nQ" ++ show qNum ++ ": " ++ text
        forM_ (zip [1..] opts) $ \(i, opt) ->
            putStrLn $ show i ++ ". " ++ opt
        putStr "Your answer (enter number): "
        hFlush stdout
        input <- getLine
        let userAns = reads input :: [(Int, String)]
        case userAns of
            [(n, _)] ->
                if n == ans
                    then do
                        putStrLn "Correct!"
                        go rest (score + 1) (qNum + 1)
                    else do
                        putStrLn $ "Wrong! Correct answer: " ++ show ans
                        go rest score (qNum + 1)
            _ -> do
                putStrLn "Invalid input, skipping..."
                go rest score (qNum + 1)
