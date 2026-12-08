1. Trace (+ 1 (* 2 3))

The outer list isn't a special form (quote, if, define, lambda), so it falls to the last case in eval: a function call.
The parts are evaluated left to right: + is looked up and gives the primitive, 1 evaluates to itself, and (* 2 3) is evaluated and gives 6.
apply receives the + primitive and the list of evaluated arguments (1 6). It returns 7.

2. Why is if a special form?
A primitive's arguments are all evaluated before the function runs. If if were a primitive, (fact (- n 1)) would be evaluated even when n is 0. That would call fact forever and the program would never stop. As a special form, if evaluates the test first and then only the branch it picks.

3. How does lookup find a?
When add3 is called, a new scope is created whose parent is the scope where the function was created, not where it was called. So lookup first checks add3's own call scope (which holds b). It doesn't find a, so it moves to the parent: the call scope of (adder 3), which holds a = 3. That scope is still alive because the closure points to it.