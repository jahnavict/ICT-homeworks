use context starter2024

# ================================================================
#  Recursion: starter file
#  Open in code.pyret.org and press Run after every part.
#
#  FILL IN    : we complete these together in class
#  EXPERIMENT : the code works; change it and see what happens
#  YOUR TURN  : write the function yourself
#
#  A `...` is a blank. Until you fill it, Pyret reports an error
#  for that function's tests. That is expected.
# ================================================================


# ----------------------------------------------------------------
#  PART 1  Sierpinski triangle
# ----------------------------------------------------------------

# EXPERIMENT
#   1. Try n = 0, 1, 2, 3 in order. What changes at each step?
#   2. Change the colour, then the size of the smallest triangle.
#   3. Replace triangle with circle, then with star.
# (The tests describe the original, so some may fail after a change.)

fun sierpinski(n :: Number) -> Image:
  if n == 0: triangle(10, "solid", "darkgreen")
  else:
    smaller = sierpinski(n - 1)
    above(smaller, beside(smaller, smaller))
  end
where:
  sierpinski(0) is triangle(10, "solid", "darkgreen")
  sierpinski(1) is
    above(sierpinski(0), beside(sierpinski(0), sierpinski(0)))
end

sierpinski(5)

# YOUR TURN (harder): the Sierpinski carpet. Start with a square.
# Each step uses 8 copies of the previous one, in a 3 by 3 grid
# with the middle left empty.


# ----------------------------------------------------------------
#  PART 2  Target
# ----------------------------------------------------------------

# EXPERIMENT
#   1. Swap the two arguments of overlay. Predict first.
#   2. Use three colours in place of two.
#   3. Change circle to square.
# (The tests describe the original, so some may fail after a change.)

fun target(n :: Number) -> Image:
  if n == 0: empty-image
  else:
    shade = if num-modulo(n, 2) == 0: "white" else: "red" end
    overlay(target(n - 1), circle(n * 10, "solid", shade))
  end
where:
  target(0) is empty-image
  target(2) is overlay(target(1), circle(20, "solid", "white"))
end

target(8)


# ----------------------------------------------------------------
#  PART 3  Rows and squares
# ----------------------------------------------------------------

# FILL IN: n squares of size 20 by 20, side by side.
fun square-row(n :: Number) -> Image:
  if n == 0: ...
  else: ...
  end
where:
  square-row(0) is empty-image
  square-row(2) is
    beside(square(20, "outline", "black"),
      square(20, "outline", "black"))
end

# FILL IN: k rows, one above another, each with n squares.
# Which number gets smaller in the recursive call?
fun square-rows(k :: Number, n :: Number) -> Image:
  if k == 0: ...
  else: ...
  end
where:
  square-rows(0, 3) is empty-image
  square-rows(2, 3) is above(square-row(3), square-row(3))
end

# FILL IN: an n by n square. Do you need recursion here?
fun square-grid(n :: Number) -> Image:
  ...
where:
  square-grid(0) is empty-image
  square-grid(2) is above(square-row(2), square-row(2))
end


# ----------------------------------------------------------------
#  PART 4  Twisting squares
# ----------------------------------------------------------------

# FILL IN: n outlined squares, one inside another. Square number n
# has side n * 15 and is turned by n * 10 degrees.
# Once it works, try twist(20), then change the angle.
fun twist(n :: Number) -> Image:
  if n == 0: ...
  else: ...
  end
where:
  twist(0) is empty-image
  twist(2) is
    overlay(twist(1), rotate(20, square(30, "outline", "purple")))
end


# ----------------------------------------------------------------
#  PART 5  Bubbles
# ----------------------------------------------------------------

# YOUR TURN: two copies of the previous picture, side by side,
# inside one big circle. image-width tells you how wide a picture is.
fun bubbles(n :: Number) -> Image:
  ...
where:
  bubbles(0) is circle(10, "solid", "navy")
  bubbles(1) is
    overlay(beside(bubbles(0), bubbles(0)),
      circle(20, "outline", "navy"))
end


# ----------------------------------------------------------------
#  PART 6  Tower
# ----------------------------------------------------------------

# FILL IN
fun tower(n :: Number) -> Image:
  if n == 0: ...
  else: ...
  end
where:
  tower(0) is empty-image
  tower(2) is above(tower(1), rectangle(80, 20, "outline", "black"))
end

# YOUR TURN: the same tower, widest brick on top.
fun upside-down(n :: Number) -> Image:
  ...
where:
  upside-down(0) is empty-image
  upside-down(2) is
    above(rectangle(80, 20, "outline", "black"), upside-down(1))
end


# ----------------------------------------------------------------
#  PART 7  Natural numbers
# ----------------------------------------------------------------

data Nat:
  | zero
  | succ(pred :: Nat)
end

# FILL IN
fun nat-to-num(n :: Nat) -> Number:
  cases (Nat) n:
    | zero => ...
    | succ(p) => ...
  end
where:
  nat-to-num(zero) is 0
  nat-to-num(succ(succ(zero))) is 2
end

# YOUR TURN: add two Nats without using Number.
fun nat-add(a :: Nat, b :: Nat) -> Nat:
  ...
where:
  nat-add(zero, succ(zero)) is succ(zero)
  nat-add(succ(zero), succ(zero)) is succ(succ(zero))
end


# ----------------------------------------------------------------
#  PART 8  Functions on numbers
# ----------------------------------------------------------------

# FILL IN
fun sum-to(n :: Number) -> Number:
  ...
where:
  sum-to(0) is 0
  sum-to(4) is 10
end

fun factorial(n :: Number) -> Number:
  ...
where:
  factorial(0) is 1
  factorial(3) is 6
end

fun power(b :: Number, n :: Number) -> Number:
  ...
where:
  power(2, 0) is 1
  power(2, 3) is 8
end

fun countdown(n :: Number) -> List<Number>:
  ...
where:
  countdown(0) is empty
  countdown(3) is [list: 3, 2, 1]
end

# YOUR TURN: multiply using only + and -
fun times(a :: Number, n :: Number) -> Number:
  ...
where:
  times(5, 0) is 0
  times(5, 3) is 15
end

# YOUR TURN: add the first n odd numbers. What do you notice?
fun sum-odds(n :: Number) -> Number:
  ...
where:
  sum-odds(0) is 0
  sum-odds(3) is 9
end


# ----------------------------------------------------------------
#  PART 9  Who gets flagged?
# ----------------------------------------------------------------

# EXPERIMENT: try different values of k, then write another rule.
# Who is marked now? Who chose the rule, and what does it not see?

fun roll(n :: Number, k :: Number) -> Image:
  if n == 0: empty-image
  else:
    shade = if num-modulo(n, k) == 0: "orange" else: "gray" end
    beside(roll(n - 1, k), square(15, "solid", shade))
  end
end


# ----------------------------------------------------------------
#  PART 10  Family trees
# ----------------------------------------------------------------

data AncTree:
  | unknown
  | person(name :: String, mother :: AncTree, father :: AncTree)
end

lata = person("Lata", unknown, unknown)
meena = person("Meena", lata, unknown)
ravi = person("Ravi", unknown, unknown)
asha = person("Asha", meena, ravi)

# FILL IN
fun count-known(t :: AncTree) -> Number:
  cases (AncTree) t:
    | unknown => ...
    | person(nm, m, f) => ...
  end
where:
  count-known(unknown) is 0
  count-known(asha) is 4
end

# YOUR TURN: is there someone with this name in the tree?
fun has-person(t :: AncTree, wanted :: String) -> Boolean:
  ...
where:
  has-person(unknown, "Lata") is false
  has-person(asha, "Lata") is true
  has-person(ravi, "Lata") is false
end


# ----------------------------------------------------------------
#  PART 11  Trees
# ----------------------------------------------------------------

data Tree:
  | leaf
  | node(value :: Number, left :: Tree, right :: Tree)
end

small-tree = node(5, node(3, leaf, leaf), node(8, leaf, leaf))

# FILL IN
fun num-leaves(t :: Tree) -> Number:
  ...
where:
  num-leaves(leaf) is 1
  num-leaves(small-tree) is 4
end

fun tree-height(t :: Tree) -> Number:
  ...
where:
  tree-height(leaf) is 0
  tree-height(small-tree) is 2
end

# YOUR TURN: add up all the values in the tree.
fun sum-tree(t :: Tree) -> Number:
  ...
where:
  sum-tree(leaf) is 0
  sum-tree(small-tree) is 16
end


# ----------------------------------------------------------------
#  YOUR OWN
# ----------------------------------------------------------------

# OPEN 1: Design a picture of your own using recursion. Write down:
#   - what n = 0 looks like
#   - how picture n is made from picture n - 1
# then write the function.

# OPEN 2: Find something around you that contains smaller things of
# the same kind (folders, replies to a comment, a knockout
# tournament, ...). Write a data definition for it, build one
# example, and write a function that answers a question you care
# about. What did your data definition leave out?
