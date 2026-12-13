
# ================================================================
#  Recursion exercises
#  Open in code.pyret.org and press Run after every part.
#
#  The recipe from last class, for every recursive function:
#    (1) SHRINK   : write examples, taking the first piece off each time
#    (2) RELATE   : how does each answer follow from the line BELOW it?
#    (3) SHORTEST : what is the answer for the smallest input, and why?
#    (4) FILL     : put (2) and (3) into the cases template
#    (5) RUN      : green means your examples agree with your code
#
#  A `...` is a blank for you to fill in. Until you fill it,
#  Pyret reports an error for that test. That is expected.
# ================================================================


# ----------------------------------------------------------------
#  PART 1  Warm-up drill (lists, like last class)
# ----------------------------------------------------------------

# 1a. On paper first. Rewrite this one step per line, like the
#     my-sum trace from class, until you reach a number:
#
#       my-len([list: 7, 8, 9])
#       = 1 + my-len([list: 8, 9])
#       = 1 + (1 + my-len([list: 9]))
#       = 1 + (1 + (1 + my-len([list:])))
#       = 1 + (1 + (1 + 0))))
#       = 1 + (1 + 1)
#       = 1 + 2
#       = 3
#
#     Which call finishes FIRST?  my-len([list:])


fun my-len(l :: List<Number>) -> Number:
  cases (List) l:
    | empty => 0
    | link(f, r) => 1 + my-len(r)
  end
end
# personal rough-note (for understanding): we put my-len(r) and not just r, because pyret expects us to provide it with a number, my-len gives the no.of numbers in the list... only r is just the list, not the number. [f = first element, r = rest of the list] [empty and link are called branches, pyret already knwos this when we type "cases (List) *name of list*]

# 1b. Rule E from the voter cards: how many people are under 18?
#     The examples are done for you. Fill in only the link branch.
#     (Hint: two different rewrites, so you need an if.)

#we need to know how many people are under 18, so we count only numbers below 18, and any numbers that's 18 or above will be 0 and not 1. 
fun count-under-18(ages :: List<Number>) -> Number:
  doc: "how many ages in the list are below 18"
  cases (List) ages:
    | empty => 0
    | link(f, r) => 
      if f < 18:
        1 + count-under-18(r)
      else:
        0 + count-under-18(r) # cause we won't count people who are 18 or above)
      end
  end
where:
  count-under-18([list: 17, 40, 16]) is 2
  count-under-18([list:     40, 16]) is 1
  count-under-18([list:         16]) is 1
  count-under-18([list:           ]) is 0
end

#personal rough-note: i think we write 1 + "count-under-18(r)" cause we are telling pyret to perform the same function we just did for the rest of the list. so it's always *name of function*(r). this is basically recursion. during every function we take an elemtn check it, and now we get to do the same thing for the rest of the elements with link(f,r).

# 1c. Write the shrinking examples yourself, then the function.
#     string-length("hi") is 2.

fun total-length(words :: List<String>) -> Number:
  doc: "the total number of characters in all the strings"
  cases (List) words:
    | empty => 0
    | link(f, r) => string-length(f) + total-length(r)
  end
where:
  total-length([list: "dal", "roti", "chai"]) is 11
  total-length([list:        "roti", "chai"]) is 8
  total-length([list:                "chai"]) is 4
  total-length([list:                      ]) is 0
end


# 1d. Is EVERYONE 18 or over?
#     Before you code: what should all-adults([list: ]) be?
#     Argue for your answer in one line: it will be a list where all the numbers in it are greater than or equal to 18. 

fun all-adults(ages :: List<Number>) -> Boolean:
  doc: "true if every age in the list is at least 18"
  cases (List) ages:
    | empty => true #this is asking what will be returned if once pyret reaches the end of the list, which will be empty/ since we've written that anyhting which will be returned is a Boolean, we can't write 0 or any number. we must write a boolean. we write true because there are no non-adults in the empty list + if we return false, then the end result will always be false irrespective of wht=ether the list actually has all-adults. 
    | link(f, r) => 
      if f < 18: false #if the first person is under-18, the list will be false immediately
      else: all-adults(r) # otherwise, if it's true, go to the first element of the rest of the list and check if it's false. if it's not false, do the same for the next element-- bascially: perform the same function to the rest of the list.
  end
  end
where:
  all-adults([list: 20, 18, 45]) is true
  all-adults([list: 20, 17, 45]) is false
  all-adults([list: 90, 17, -5]) is false
  all-adults([list: 200, 90, 45]) is true
end


# 1e. Spot the bug. Each was meant to be count-under-18.
#     For each: which of the examples in 1b would FAIL, and why?
#
#     (i)    | empty => 1
#            | link(f, r) => if f < 18: 1 + count-under-18(r)
#                            else: count-under-18(r) end
#         
#
#     (ii)   | empty => 0
#            | link(f, r) => if f < 18: 1 + count-under-18(r)
#                            else: 0 end
#         
#
#     (iii)  | empty => 0
#            | link(f, r) => if f < 18: 1 + count-under-18(ages)
#                            else: count-under-18(r) end
#
#
#   (i)    All of them will fail because when we reach the end of the list and the list is empty, we're adding 1 randomly even if there is no one actually under-18 there. hence this function will give (actual answer + 1)
  
#   (ii)  "count-under-18([list: 17, 40, 16]) is 2" and "count-under-18([list:     40, 16]) is 1" will be wrong-- Because it should be (0 + count-under-18(r)), or else it will stop with 0 and not continue with the rest of the list. we cannot reach 16, because 40 makes the function stop by adding 0.
  
#   (iii) "count-under-18([list: 17, 40, 16]) is 2" and "count-under-18([list:         16]) is 1" will fail because the programme won't run-- because it keeps looping and never reaches the end-- because we have instructed it to start again with the whole list (ages) and not the remaining list (r).



# ----------------------------------------------------------------
#  PART 2  A new kind of data: words made of a and b
#
#  No lists in this part! We will build our own data from scratch.
#
#  Pyret lets you invent new kinds of data with `data`.
#  Read the definition below out loud:
#
#    "A Word is either
#        a                        the one-letter word "a", or
#        b                        the one-letter word "b", or
#        join(first, rest)        a letter, a or b, joined on in
#                                 front of the rest, a shorter Word."
#
#  The definition uses Word inside itself, just as my-sum used
#  my-sum inside itself. That is what lets a Word be as long as
#  you like.
#
#  OUR RULE: the first of a join is always a single letter, a or b.
#  (Pyret will not check this for us. In 2f we find out what
#  happens if somebody breaks the rule.)
#
#  NOTE: a and b are now names of words. Do not use a or b as
#  the name of anything else in this file.
# ----------------------------------------------------------------

data Word:
  | a
  | b
  | join(first :: Word, rest :: Word)
end

# Some words, built from the inside out:
w-b   = b                                # the word "b"
w-ab  = join(a, b)                       # the word "ab"
w-bab = join(b, join(a, b))              # the word "bab"
w-aab = join(a, join(a, b))              # the word "aab"

# What w-bab looks like inside. Each join is a box with two
# slots, first and rest. The rest slot holds a whole Word:
#
#   w-bab
#   ┌ join ─────────────────────┐
#   │ first: b                  │
#   │ rest:  ┌ join ──────────┐ │       the word "ab"
#   │        │ first: a       │ │
#   │        │ rest:  b       │ │       the word "b"
#   │        └────────────────┘ │
#   └───────────────────────────┘
#
# The same thing drawn as a tree. Read the letters along the
# left edge, top to bottom, and finish with the last one:
#
#        join
#       /    \
#      b     join
#           /    \
#          a      b          b, a, b  =  "bab"

# 🛑 Do Now! Press Run, then type  w-aab  in the right-hand pane.
#    Then type  w-aab.first  and  w-aab.rest .  

#    What do you get? 
#    ANSWER: w-aab is join(a, join(a,b)); w-aab.first is a; w-aab.rest is join(a, b).

#    What is  w-aab.rest.rest ? ANSWER:  b
#    And  w-aab.rest.rest.rest ?  Why?  ANSWER: Invalid/Error because it's just a three-letter word. for this call to be valid, it should have been a four-letter word.
#
# 🛑 Do Now! Lists can be empty. Can you build a Word with no
#    letters at all?  NO, because a word has to have atleast one letter. 


# 2a. A worked example (read it, then press Run).
#     spell turns a Word into a String, so we can read it easily.
#     Same recipe as my-sum, with one change: a Word never gets
#     down to empty. It stops at a single letter, so there are
#     TWO shortest answers, one for a and one for b.

fun spell(w :: Word) -> String:
  doc: "the word as a string of a's and b's"
  cases (Word) w:
    | a => "a"                                     # (3) shortest words
    | b => "b"
    | join(f, r) =>
      if f == a:
        "a" + spell(r)                             # (2) "a" in front of
      else:                                        #     the line below
        "b" + spell(r)
      end
  end
where:                                             # (1) shrink the word
  spell(join(a, join(a, b))) is "aab"
  spell(join(a, b))          is "ab"
  spell(b)                   is "b"
  spell(a)                   is "a"
end


# 2b. Build these words yourself. The checks below tell you if
#     you got them right. Write each one on paper first,
#     starting from the LAST letter and working outwards.

w-baba = join(b, join(a, join(b,a)))      # the word "baba"
w-abba = join(a, join(b, join(b,a)))      # the word "abba"
w-bbb  = join(b, join(b,b))      # the word "bbb"
w-a    = a      # the word "a"

check "2b: my words":
  spell(w-baba) is "baba"
  spell(w-abba) is "abba"
  spell(w-bbb)  is "bbb"
  spell(w-a)    is "a"
end


# 2c. How many letters in a word? The shrinking examples are
#     started for you. Finish them, then fill in the function.

fun word-length(w :: Word) -> Number:
  doc: "how many letters the word has"
  cases (Word) w:
    | a => 1
    | b => 1
    | join(f, r) => 1 + word-length(r)
  end
where:
  word-length(join(b, join(a, b))) is 3
  word-length(join(a, b))          is 2
  word-length(b)                   is 1
  word-length(a)                   is 1
end


# 2d. How many a's in a word? This time write ALL the shrinking
#     examples yourself, starting from the word "baba".
#     (Hint: look at 1b. Same shape, but how many shortest
#     answers do you need now?)

fun count-a(w :: Word) -> Number:
  doc: "how many of the letters in the word are a"
  cases (Word) w:
    |a => 1
    |b => 0
    |join(f, r) => 
      if f == a: 1 + count-a(r)
      else: 0 + count-a(r)
      end
  end
  
  where:
  count-a(join(b, join(a, join(b,a)))) is 2
  count-a(join(a, join(b,a))) is 2
  count-a(join(b,a)) is 1
  count-a(a) is 1
end


# 2e. 🛑 Do Now! Put word-length next to my-len from 1a.
# fun word-length(w :: Word) -> Number:
#   doc: "how many letters the word has"
#   cases (Word) w:
#     | a => 1
#     | b => 1
#     | join(f, r) => 1 + word-length(r)
#   end
  
  
# fun my-len(l :: List<Number>) -> Number:
#   cases (List) l:
#     | empty => 0
#     | link(f, r) => 1 + my-len(r)
#   end
# end  
#     Fill in the table:
#
#        Lists                 Words
#        -----                 -----
#        empty => 0            a => 1; b => 1
#        link(f, r)            join(f, r)
#        cases (List)          cases (Word)
#
#     (i)  Lists have one shortest answer, Words have two. Why? 
#     In Lists, the shortest answer can be derived from only "empty", which is 0. But with Wors, the shortest answer, 1, can come from either a or b.
#     (ii) Now look again at the fact from the practicum:
#             [list: 4, 5, 6]  is  link(4, link(5, link(6, empty)))
#          What do you think List's own data definition looks like?
#          Write it here, in the style of Word: 
#         ANSWER: 
# data List:
#   | empty
#   | link(first, rest :: List)
# end
#
#


# 2f. What if we join a WORD on to a word?
#     Our rule says the first of a join must be a or b. But the
#     definition says  first :: Word , so Pyret lets this through:

w-odd = join(join(a, b), b)     # somebody meant the word "abb"

#     (i)   Press Run. Does Pyret complain about w-odd?  NO
#     (ii)  PREDICT, then type into the right-hand pane:
#              spell(w-odd)    word-length(w-odd)    count-a(w-odd)
#           Which answers are wrong? Trace one by hand to see why.
#           Prediction: "abb", 3, 1; Real: "bb", 2, 0. 
#           THERE'S AN ERROR: join(f, r) is still first followed by rest, so f is join(a, b) and r is b. In spell(w-odd), the branch checks if f == a:. Since join(a, b) is not equal to a, it falls into the else: branch and treats the entire join(a, b) as "b", ignoring the a inside f.


#     (iii) Write word-length-2, which gives the right length even
#           when first is a whole word. Hint: the length of
#           join(f, r) is the length of f plus the length of r.
#           How many recursive calls does the join branch make now? ANSWER:2 recursive calls (word-length-2(f) and word-length-2(r)).

fun word-length-2(w :: Word) -> Number:
  doc: "how many letters, even if the first of a join is a whole word"
  cases (Word) w:
    | a => 1
    | b => 1
    | join(f, r) => word-length-2(f) + word-length-2(r)
  end
where:
  word-length-2(w-odd) is 3
  # 2c examples:
  word-length-2(a) is 1
  word-length-2(b) is 1
  word-length-2(join(a, b)) is 2
  word-length-2(join(a, join(b, b))) is 3
end


#     (iv)  Build the word "abab" in THREE different ways using
#           joins of words. 
abab-1 = join(a, join(b, join(a, b)))      # follows the rule
abab-2 = join(join(a, b), join(a, b))
abab-3 = join(join(join(a, b), a), b)

# - Do they all spell "abab"? No: spell(abab-1) is "abab", but spell(abab-2) is "bb" and spell(abab-3) is "bab" because spell treats any join in the first position as "b".
# - Equal with ==? No (abab-1 == abab-2 is false). Pyret compares how the joins are structured, not the letters they represent.
# - Is that a problem? Yes: functions like spell and == break when the same word can be built in multiple ways.
# - Which follows our rule? abab-1, because the first argument of every join is a single letter (a or b).

#    #     (v)   Our rule lives only in a comment. Can we make Pyret
#           check it for us? Idea: give letters their OWN kind of
#           data, called Letter, with just a and b in it. Then
#           change Word so that the first of a join must be a
#           Letter, not a Word.
#           Write both data definitions below, AS COMMENTS (a and
#           b are already taken in this file, so Pyret would
#           complain if you ran them).
#
# data Letter:
#   | a
#   | b
# end
#
# data Word:
#   | one-letter(l :: Letter)
#   | join(first :: Letter, rest :: Word)
# end
#
#           Then think:
#           - A Word still needs a shortest case. What does a
#             one-letter word look like now?
#             It has to be wrapped in the new constructor, like one-letter(a) or one-letter(b), instead of bare a or b.
#
#           - How would you write w-odd now? What would Pyret do?
#             join(join(one-letter(a), one-letter(b)), one-letter(b))
#             Pyret would refuse to run it and give a type error, because join's first argument expects a Letter, not a Word.
#
#           - Which of spell, word-length and word-length-2 would
#             you still need? Which ones change?
#             - word-length-2 is no longer needed because first can never be a whole Word anymore.
#             - spell, word-length, and count-a are still needed, and they all change slightly: their base cases become `| one-letter(l) => ...` instead of `| a =>` and `| b =>`.

# 2g. 🎨 Draw a word. Each a is a red square and each b is a
#     blue square, side by side:

red-sq  = square(30, "solid", "red")      # how we draw a
blue-sq = square(30, "solid", "blue")     # how we draw b

#     Type  beside(red-sq, blue-sq)  in the right-hand pane:
#     that is the picture of "ab".
#     Write  draw-word , following our rule. Compare it with spell:
#     what plays the part of "a", "b" and + ?

fun draw-word(w :: Word) -> Image:
  doc: "a red square for each a, a blue square for each b, left to right"
  cases (Word) w:
    |a => red-sq
    |b => blue-sq
    |join(f, r) =>
      if f == a: beside(red-sq, draw-word(r))
      else: beside(blue-sq, draw-word(r))
      end
  end
where:
  draw-word(join(a, join(b, b))) is beside(red-sq, beside(blue-sq, blue-sq))
  draw-word(join(b, b)) is beside(blue-sq, blue-sq)
  draw-word(b) is blue-sq
end
# ANSWER: 
# - "a" becomes red-sq
# - "b" becomes blue-sq
# - + (string concatenation) becomes beside(..., ...)

#     Then type  draw-word(w-baba)  and  draw-word(w-odd) .
#     Which picture is wrong? Could you tell from the picture alone?
# ANSWER:
# - draw-word(w-odd) is wrong: instead of drawing red-blue-blue ("abb"), it draws only TWO blue squares ("bb"), because f is join(a, b) which fails `f == a` and falls into the else branch.
# - You could NOT tell from the picture alone that it was wrong, because two blue squares looks identical to a valid drawing of "bb" (draw-word(join(b, b))).


# ----------------------------------------------------------------
# 3a. 🏏 An over (well, part of one). Each ball is one of:
#        dot (0 runs), single (1 run), four, six, or wicket.
#
#     (i)   Write  data Over .
#     (ii)  Build "four, dot, wicket, six" and one more of your own.
#     (iii) Write  runs  : how many runs were scored.
#     (iv)  Write  wickets  : how many wickets fell.
#     Shrinking examples first, every time!
#     How many shortest answers does each function need?
#     Answer: 5 shortest answers (one for each single-ball variant: dot, single, four, six, and wicket).

# your data definition:
data Over:
  | dot
  | single
  | four
  | six
  | wicket
  | bowl(first :: Over, rest :: Over)
end

# your overs:
over-1 = bowl(four, bowl(dot, bowl(wicket, six)))
over-2 = bowl(single, bowl(four, dot))

# your functions:
fun runs(o :: Over) -> Number:
  doc: "total runs scored in the over"
  cases (Over) o:
    | dot => 0
    | single => 1
    | four => 4
    | six => 6
    | wicket => 0
    | bowl(f, r) => runs(f) + runs(r)
  end
where:
  runs(bowl(four, bowl(dot, bowl(wicket, six)))) is 10
  runs(bowl(dot, bowl(wicket, six)))              is 6
  runs(bowl(wicket, six))                         is 6
  runs(six)                                       is 6
  runs(four)                                      is 4
  runs(single)                                    is 1
  runs(dot)                                       is 0
  runs(wicket)                                    is 0
end

fun wickets(o :: Over) -> Number:
  doc: "total wickets that fell in the over"
  cases (Over) o:
    | dot => 0
    | single => 0
    | four => 0
    | six => 0
    | wicket => 1
    | bowl(f, r) => wickets(f) + wickets(r)
  end
where:
  wickets(bowl(four, bowl(dot, bowl(wicket, six)))) is 1
  wickets(bowl(dot, bowl(wicket, six)))              is 1
  wickets(bowl(wicket, six))                         is 1
  wickets(wicket)                                    is 1
  wickets(six)                                       is 0
  wickets(four)                                      is 0
  wickets(single)                                    is 0
  wickets(dot)                                       is 0
end


# 3b. 🚆 A train. Each coach is one of:
#        engine, sleeper, ac, or general.
#
#     (i)   Write  data Train  and build two trains.
#     (ii)  Write  count-ac  : how many AC coaches.
#     (iii) Write  has-engine  : is there at least one engine?
#           What is the answer for a train of just one coach?
#           (There are four different one-coach trains!)
#           Answer: true for engine; false for sleeper, ac, and general.

# your code:
data Train:
  | engine
  | sleeper
  | ac
  | general
  | couple(first :: Train, rest :: Train)
end

train-1 = couple(engine, couple(ac, couple(sleeper, general)))
train-2 = couple(ac, couple(ac, sleeper))

fun count-ac(t :: Train) -> Number:
  doc: "how many AC coaches are in the train"
  cases (Train) t:
    | engine => 0
    | sleeper => 0
    | ac => 1
    | general => 0
    | couple(f, r) => count-ac(f) + count-ac(r)
  end
where:
  count-ac(couple(engine, couple(ac, couple(sleeper, general)))) is 1
  count-ac(couple(ac, couple(sleeper, general)))                 is 1
  count-ac(couple(sleeper, general))                            is 0
  count-ac(ac)                                                  is 1
  count-ac(engine)                                              is 0
  count-ac(sleeper)                                             is 0
  count-ac(general)                                             is 0
end

fun has-engine(t :: Train) -> Boolean:
  doc: "whether the train has at least one engine"
  cases (Train) t:
    | engine => true
    | sleeper => false
    | ac => false
    | general => false
    | couple(f, r) => has-engine(f) or has-engine(r)
  end
where:
  has-engine(couple(engine, couple(ac, couple(sleeper, general)))) is true
  has-engine(couple(ac, couple(sleeper, general)))                 is false
  has-engine(couple(sleeper, general))                            is false
  has-engine(engine)                                              is true
  has-engine(ac)                                                  is false
  has-engine(sleeper)                                             is false
  has-engine(general)                                             is false
end


# 3c. Your own. Think of something in your life that is a line
#     of things, where each thing is one of a few kinds
#     (a thali, a playlist of moods, a bus route, a queue ...).
#     Write: the data definition, two example values, and two
#     recursive functions with shrinking examples.
#     Then swap with your neighbour: can they read your data
#     definition out loud, the way we read Word?

# your code:
data Playlist:
  | chill
  | hype
  | sad
  | next-song(first :: Playlist, rest :: Playlist)
end

morning-mix = next-song(chill, next-song(hype, chill))
workout-mix = next-song(hype, next-song(hype, next-song(chill, hype)))

fun playlist-minutes(p :: Playlist) -> Number:
  doc: "total length of the playlist in minutes (chill=4, hype=3, sad=5)"
  cases (Playlist) p:
    | chill => 4
    | hype => 3
    | sad => 5
    | next-song(f, r) => playlist-minutes(f) + playlist-minutes(r)
  end
where:
  playlist-minutes(next-song(chill, next-song(hype, sad))) is 12
  playlist-minutes(next-song(hype, sad))                   is 8
  playlist-minutes(sad)                                    is 5
  playlist-minutes(hype)                                   is 3
  playlist-minutes(chill)                                  is 4
end

fun count-hype(p :: Playlist) -> Number:
  doc: "how many hype songs are in the playlist"
  cases (Playlist) p:
    | chill => 0
    | hype => 1
    | sad => 0
    | next-song(f, r) => count-hype(f) + count-hype(r)
  end
where:
  count-hype(next-song(chill, next-song(hype, hype))) is 2
  count-hype(next-song(hype, hype))                   is 2
  count-hype(hype)                                    is 1
  count-hype(chill)                                   is 0
  count-hype(sad)                                     is 0
end# ----------------------------------------------------------------
#  PART 4  🌶️ Stretch
# ----------------------------------------------------------------

# 4a. Write  swap  , which turns every a into b and every b into a.
#        spell(swap(w-aab)) is "bba"
#     The answer is a Word, so the join branch builds a join.
#     (Compare with my-doubles from class.)

fun swap(w :: Word) -> Word:
  doc: "the same word with every a turned into b, and every b into a"
  cases (Word) w:
    | a => b
    | b => a
    | join(f, r) => join(swap(f), swap(r))
  end
where:
  spell(swap(w-aab)) is "bba"
  # your shrinking examples:
  swap(join(a, join(a, b))) is join(b, join(b, a))
  swap(join(a, b))          is join(b, a)
  swap(b)                   is a
  swap(a)                   is b
end


# 4b. Write  glue  , which puts two words together, FOLLOWING
#     OUR RULE (so no join of a word on to a word!).
#        spell(glue(w-ab, w-bab)) is "abbab"
#     Which of the two words do you take apart with cases?
#     What is glue(a, w2)?
#     (Compare with my-append from class.)
#
#     Answers:
#     - Take apart w1 with cases (and leave w2 whole).
#     - glue(a, w2) is join(a, w2).

fun glue(w1 :: Word, w2 :: Word) -> Word:
  doc: "all the letters of w1, then all the letters of w2, built by our rule"
  cases (Word) w1:
    | a => join(a, w2)
    | b => join(b, w2)
    | join(f, r) => join(f, glue(r, w2))
  end
where:
  spell(glue(w-ab, w-bab)) is "abbab"
  # your shrinking examples (shrink w1):
  glue(join(a, join(b, a)), w-bab) is join(a, join(b, join(a, w-bab)))
  glue(join(b, a), w-bab)          is join(b, join(a, w-bab))
  glue(a, w-bab)                   is join(a, w-bab)
  glue(b, w-bab)                   is join(b, w-bab)
end


# 4c. Here is data with only ONE kind of letter, so we leave the
#     letter out altogether:

data Tally:
  | one-mark
  | mark(rest :: Tally)
end

#     (i)   Build the tally for three:  mark(mark(one-mark))
tally-3 = mark(mark(one-mark))

#     (ii)  Write  tally-value :: Tally -> Number  so that the
#           tally above gives 3.
fun tally-value(t :: Tally) -> Number:
  doc: "convert a tally into its number value"
  cases (Tally) t:
    | one-mark => 1
    | mark(r) => 1 + tally-value(r)
  end
where:
  tally-value(mark(mark(one-mark))) is 3
  tally-value(mark(one-mark))       is 2
  tally-value(one-mark)             is 1
end

#     (iii) Write  add-tallies :: Tally, Tally -> Tally .
#           Which function from 4b does it look like?
#           Answer: It has the exact same shape as glue (4b).
fun add-tallies(t1 :: Tally, t2 :: Tally) -> Tally:
  doc: "combine two tallies into one"
  cases (Tally) t1:
    | one-mark => mark(t2)
    | mark(r) => mark(add-tallies(r, t2))
  end
where:
  add-tallies(mark(mark(one-mark)), mark(one-mark)) is mark(mark(mark(mark(one-mark))))
  add-tallies(mark(one-mark), mark(one-mark))       is mark(mark(mark(one-mark)))
  add-tallies(one-mark, mark(one-mark))             is mark(mark(one-mark))
end

#     (iv)  Which number can a Tally never be? What one line
#           would you add to Tally to fix that?
#     Mathematicians build the counting numbers exactly this way.
#
#     Answers:
#     - A Tally can never represent 0 (zero), because the smallest constructor is one-mark (1).
#     - To fix that, add `| zero-marks` (or `| empty-tally`) as a variant in `data Tally:`.

# ----------------------------------------------------------------
#  EXIT TICKET (answer as comments before you leave)
#  1. In the definition of Word, which part makes it recursive?
#  2. Why do the word-length examples stop at a single letter,
#     and not at an empty word?
# ----------------------------------------------------------------

# 1. The `join(first :: Word, rest :: Word)` variant makes it recursive, because `Word` refers to itself in its own field types (`first` and `rest` are both `Word`s).
# 2. Because `data Word` has no empty-word variant—the smallest possible values in `Word` are the single letters `a` and `b`, so recursion hits its base cases there.
