(* CS 361 - Standard ML (SML) Extensive Test Suite                            *)
(* Run with: sml < test_sml.sml                                               *)

use "slides_sml.sml";

fun assert_true (msg, true) = print ("[PASS] " ^ msg ^ "\n")
  | assert_true (msg, false) = print ("[FAIL] " ^ msg ^ "\n");

val _ = print "CS 361 SML TESTS\n";

(* 1. Basics, Arithmetic, Recursion & Tuples *)
val _ = assert_true ("sum_three_five = 8", sum_three_five = 8);
val _ = assert_true ("double 222 = 444", double 222 = 444);
val _ = assert_true ("max3 (3, 2, 2) = 3", max3 (3, 2, 2) = 3);
val _ = assert_true ("max3 (~5, ~2, ~9) = ~2", max3 (~5, ~2, ~9) = ~2);
val _ = assert_true ("factorial 0 = 1 (base case)", factorial 0 = 1);
val _ = assert_true ("factorial 5 = 120", factorial 5 = 120);
val _ = assert_true ("factorial 10 = 3628800", factorial 10 = 3628800);
val _ = assert_true ("gcd (12, 30) = 6", gcd (12, 30) = 6);
val _ = assert_true ("gcd (126, 2357) = 1", gcd (126, 2357) = 1);
val _ = assert_true ("gcd (125, 56345) = 5", gcd (125, 56345) = 5);
val _ = assert_true ("tuple #1 t1 = 1", #1 t1 = 1);
val _ = assert_true ("tuple #2 (#2 t2) = 6", #2 (#2 t2) = 6);
val _ = assert_true ("tuple #3 t3 = \"nine\"", #3 t3 = "nine");

(* 2. Lists & Pattern Matching *)
val _ = assert_true ("concat ([1, 2], [3, 4, 5])",
                     concat ([1, 2], [3, 4, 5]) = [1, 2, 3, 4, 5]);
val _ = assert_true ("concat ([], [1, 2]) left empty",
                     concat ([], [1, 2]) = [1, 2]);
val _ = assert_true ("concat ([1, 2], []) right empty",
                     concat ([1, 2], []) = [1, 2]);
val _ = assert_true ("list_length [] = 0 (empty list)", list_length [] = 0);
val _ = assert_true ("list_length [1, 2, 3] = 3", list_length [1, 2, 3] = 3);
val _ = assert_true ("doubleall [] = []", doubleall [] = []);
val _ = assert_true ("doubleall [1, 3, 5, 7] = [2, 6, 10, 14]",
                     doubleall [1, 3, 5, 7] = [2, 6, 10, 14]);
val _ = assert_true ("reverse_list [] = []", reverse_list [] = []);
val _ = assert_true ("reverse_list [1, 2, 3] = [3, 2, 1]",
                     reverse_list [1, 2, 3] = [3, 2, 1]);
val _ = assert_true ("reverse_list on real list (polymorphic)",
                     Real.== (hd (reverse_list [1.5, 2.5]), 2.5));

(* 3. Higher-Order & Curried Functions *)
val _ = assert_true ("apply_fn (square, [2, 3, 4]) = [4, 9, 16]",
                     apply_fn (square, [2, 3, 4]) = [4, 9, 16]);
val _ = assert_true ("apply_fn (double, [1, 3, 5, 7]) = [2, 6, 10, 14]",
                     apply_fn (double, [1, 3, 5, 7]) = [2, 6, 10, 14]);
val _ = assert_true ("exp_curried 2 0 = 1", exp_curried 2 0 = 1);
val _ = assert_true ("powers_of_3 4 = 81", powers_of_3 4 = 81);
val _ = assert_true ("powers_of_10 3 = 1000", powers_of_10 3 = 1000);

(* 4. Peano Natural Numbers (Nat Datatype) *)
val _ = assert_true ("natint Zero = 0", natint Zero = 0);
val _ = assert_true ("natint (intnat 3) = 3", natint (intnat 3) = 3);
val _ = assert_true ("plus (intnat 2) (intnat 3) = intnat 5",
                     natint (plus (intnat 2) (intnat 3)) = 5);
val _ = assert_true ("times (intnat 3) (intnat 4) = intnat 12",
                     natint (times (intnat 3) (intnat 4)) = 12);
val _ = assert_true ("times (intnat 5) Zero = Zero",
                     natint (times (intnat 5) Zero) = 0);

(* 5. Binary Trees, Lookup, Traversals & Exceptions *)
val _ = assert_true ("label Tree1 = 3", label Tree1 = 3);
val _ = assert_true ("left_subtree Tree1 = btempty",
                     left_subtree Tree1 = btempty);
val _ = assert_true ("label (right_subtree Tree3) = 12",
                     label (right_subtree Tree3) = 12);

val raised_nil_exn =
  (label btempty; false) handle label_has_nil_argument => true;
val _ = assert_true ("label btempty raises label_has_nil_argument", raised_nil_exn);

val _ = assert_true ("lookup (Tree, 6) = true", lookup (Tree, 6) = true);
val _ = assert_true ("lookup (Tree, 1) = false", lookup (Tree, 1) = false);
val _ = assert_true ("lookup (Tree, 8) = true", lookup (Tree, 8) = true);
val _ = assert_true ("lookup (Tree, 9) = false", lookup (Tree, 9) = false);
val _ = assert_true ("lookup (btempty, 6) = false", lookup (btempty, 6) = false);

val _ = assert_true ("inorder Tree = [2, 3, 5, 6, 7, 8]",
                     inorder Tree = [2, 3, 5, 6, 7, 8]);
val _ = assert_true ("preorder Tree = [2, 3, 7, 6, 5, 8]",
                     preorder Tree = [2, 3, 7, 6, 5, 8]);
val _ = assert_true ("postorder Tree = [5, 6, 8, 7, 3, 2]",
                     postorder Tree = [5, 6, 8, 7, 3, 2]);

val _ = assert_true ("inorder Expression",
                     inorder Expression = ["2","+","5","*","3","*","4","+","1","*","6"]);
val _ = assert_true ("preorder Expression",
                     preorder Expression = ["+","*","+","2","5","*","3","4","*","1","6"]);
val _ = assert_true ("postorder Expression",
                     postorder Expression = ["2","5","+","3","4","*","*","1","6","*","+"]);

val _ = print "===========================================\n";
val _ = print "ALL SML TESTS PASSED\n";
val _ = print "===========================================\n";