/*
GameMaker Language (GML) categorizes its reserved keywords into control flow, variables/scope, operators, instance references, and built-in constants. None of these words can be used as custom variable, function, or asset names.

1. Control Flow & Loops

These keywords control the execution order of your code (documented under GML Language Features):
• Conditionals. if, else, switch, case, default
• Loops. for, while, do, until, repeat, with
• Flow interruption. break, continue, exit, return
• Legacy code blocks. begin, end (replacements for { and })
• Error handling. try, catch, finally, throw

2. Variables, Functions & Scope

These keywords define how data and functions are created and accessed:
• Variable declarations. var (local scope), globalvar (deprecated global declaration), static (persistent function/struct variables)
• Scope prefixes. global (accesses global variables via global.variable_name)
• Functions & Constructors. function, constructor, new, delete
• Data & Macros. enum, #macro, #region, #endregion

3. Instance & Struct Keywords

These keywords target specific instances or structs in a room (covered in the Instance Keywords documentation):
• self. Refers to the current instance or struct running the code.
• other. Refers to the other instance involved in a collision event, or the calling instance outside a with statement.
• all. Targets every active instance currently in the room.
• noone. Represents an empty instance reference (used when a check finds no matching instance).

4. Word-Based Operators

In addition to symbols like && or ||, GML reserves English words as operators:
• Logical operators. and, or, xor, not
• Math operators. div (integer division), mod (modulo/remainder)

5. Built-in Values & Constants

These represent fixed data values and cannot be reassigned:
• Booleans. true, false
• Null/Empty states. undefined, noone, NaN, infinity
• Math constants. pi
• Special pointers. pointer_null, pointer_invalid
*/