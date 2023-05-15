<img
src="https://raw.github.com/wiki/alice-adventures/Alice/Alice_Adventures.png"
width="250">

# CLI Tutorial

This tutorial shows how to implement a Problem solution using the
`Project_Euler.CLI` interface. It also include a brief introduction to OOP in
Ada for those with OOP knowledge that are starting in Ada.

## Introduction to OOP in Ada

Ada has comprehensive support for object-oriented programming (OOP) through
tagged types and interfaces. Tagged types¹ allow the creation of user-defined
types that can have operations and attributes associated with them, making them
objects. These objects can be dynamically created and manipulated at runtime.
Tags provide a means of classifying objects based on their type hierarchy,
enabling polymorphism and inheritance.

Interfaces in Ada  define a contract of operations that can be implemented by
tagged types. This allows for interface-based programming and promotes code
reuse and modularity. By defining operations in interfaces, multiple types can
implement those operations, providing flexibility and extensibility.

With tagged types and interfaces, Ada supports key features of object-oriented
programming, such as encapsulation, polymorphism, inheritance, and modularity.
This allows developers to write modular and reusable code, design flexible and
extensible systems, and take advantage of object-oriented design principles in
their Ada programs.

## Overall Design of Project Euler

From the package diagram in Figure-1:

  * The interface `Problem_Interface` contains the specification of subprograms
    (procedures and functions). For an Implementation to be compliant with the
    interface it must implement all specified abstract subprograms, at least.

  * Ada interfaces cannot provide any implementation, so functions are abstract
    and procedures can be either abstract or null.

  * Subprograms in italic face are abstract, e.g. `Number : Natural` is an
    abstract function called `Number` that returns a `Natural` number. It is
    mandatory that types implementing thin interface provide an implementation
    of the function.

   * Subprograms in regular face are not abstract: they are procedures with a
     null implementation, e.g. `Configure_Options`. Types implementing this
     interface can optionally provide an implementation.

<p align="center">
   <br>
   <img src="package-diagram-cli.png" width="90%"/>
   <br>
   <b>Figure-1</b>&nbsp; <i>Package diagram of Project_Euler</i>
   <br><br>
</p>

Package diagram in Figure-1 translates into Ada as:

```ada
   with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
   with Parse_Args;            use Parse_Args;

   package Project_Euler.CLI.Problems is

      type Problem_Interface is limited interface;

      function Number (Problem : Problem_Interface) return Natural is abstract;
      function Title  (Problem : Problem_Interface) return String  is abstract;
      function Brief  (Problem : Problem_Interface) return String  is abstract;

      procedure Configure_Options (Problem : Problem_Interface;
                                   Parser  : in out Argument_Parser) is null;

      procedure Parse_Options (Problem : in out Problem_Interface;
                               Parser  : Argument_Parser) is null;

      function Answer (Problem : Problem_Interface;
                       Notes   : in out Unbounded_String)
               return String is abstract;

   end Project_Euler.CLI.Problems;
```
<p align="center"><b>Listing-1</b>&nbsp; <i>project_euler-cli-problems.ads</i><br><br></p>

With this design in mind, implementing a solution for a Project Euler problem in Alice using the CLI interface consist in giving an implementation that is compliant with the interface `Problem_Interface`.

## Starting to Code

For now, we won't consider procedures to work with additional options,
`Configure_Options` and `Parse_Options`. Just mention that you can make your
algorithm behave depending on arguments that users set at program startup. These
can be flags, integer values or whatever option you need.

Considering the smallest specification to implement, a `Problem_Type` must be as
shown in Figure-2.

<p align="center" class="text-small">
   <br>
   <img src="package-diagram-problem.png" width="63.53%"/>
   <br>
   <b>Figure-2</b>&nbsp; <i>Package diagram of Problem_Type</i>
   <br><br>
</p>

Your package specification translated into Ada should be, approximately:

```ada
   with Ada.Strings.Unbounded;      use Ada.Strings.Unbounded;
   with Project_Euler.CLI.Problems; use Project_Euler.CLI.Problems;

   package Problem_0001 is

      type Problem_Type is new Problem_Interface;

      overriding function Number (Problem : Problem_Type) return Natural is (1);

      overriding function Title (Problem : Problem_Type) return String is
         ("Multiples of 3 or 5");

      overriding function Brief (Problem : Problem_Type) return String is
         ("Find the sum of all multiples of 3 or 5 below 1000.");

      overriding function Answer (Problem : Problem_Type;
                                  Notes   : in out Unbounded_String)
                          return String is abstract;

   end Problem_0001;
```
<p align="center"><b>Listing-2</b>&nbsp; <i>problem_0001.ads</i><br><br></p>

And the package body:

```ada
   package body Problem_0001 is

      overriding function Answer (Problem : Problem_Type;
                                  Notes   : in out Unbounded_String)
                          return String
      is
         Number      : Natural := 3;
         Σ_Multiples : Natural := 0;
      begin

         loop
            if Number mod 3 = 0 or else Number mod 5 = 0 then
               Σ_Multiples := @ + Number;
            end if;

            exit when Number = 1_000;
            Number := @ + 1;
         end loop;

         return Σ_Multiples'Image;
      end Answer;

   end Problem_0001;
```
<p align="center"><b>Listing-3</b>&nbsp; <i>problem_0001.adb</i><br><br></p>

---
¹Aka *classes* in other OOP programming languages, like C++ or Java.
