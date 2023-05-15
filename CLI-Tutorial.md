<img
src="https://raw.github.com/wiki/alice-adventures/Alice/Alice_Adventures.png"
width="250">

# CLI Tutorial

This tutorial shows how to implement a Problem solution using the
`Project_Euler.CLI` interface.

## Introduction to OOP in Ada

Ada has comprehensive support for object-oriented programming (OOP) through
tagged types and interfaces. Tagged types¹ allow the creation of user-defined
types that can have operations and attributes associated with them, making them
objects. These objects can be dynamically created and manipulated at runtime.
Tags provide a means of classifying objects based on their type hierarchy,
enabling polymorphism and inheritance.

IInterfaces in Ada 2012 define a contract of operations that can be implemented
by tagged types. This allows for interface-based programming and promotes code
reuse and modularity. By defining operations in interfaces, multiple types can
implement those operations, providing flexibility and extensibility.

With tagged types and interfaces, Ada 2012 supports key features of
object-oriented programming, such as encapsulation, polymorphism, inheritance,
and modularity. This allows developers to write modular and reusable code,
design flexible and extensible systems, and take advantage of object-oriented
design principles in their Ada programs.

## Overall Design of Project Euler

This is package diagram

<p align="center">
   <img src="package-diagram-cli.png" width="85%"/>
</p>

Translates to

```ada
   package Project_Euler.CLI.Problems is

      type Problem_Interface is limited interface with null record;

      function Number (Problem : Problem_Interface) return Natural is abstract;
      function Title  (Problem : Problem_Interface) return String  is abstract;
      function Brief  (Problem : Problem_Interface) return String  is abstract;

      procedure Configure_Options (Problem : Problem_Interface;
                                   Parser : in out Argument_Parser) is null;
      procedure Parse_Options     (Problem : Problem_Interface;
                                   Parser : in out Argument_Parser) is null;

      function Answer (Problem : Problem_Interface;
                       Notes   : in out Unbounded_String)
               return String is abstract;

   end Project_Euler.CLI.Problems;
```

---
¹Aka *classes* in other OOP programming languages, like C++ or Java.
