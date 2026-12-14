(* CS 361 - Standard ML (SML) Code from Lecture Slides                        *)

(* 1. Expressions, Value Bindings & Basic Functions *)
val three = 3;
val five = 3 + 2;
val sum_three_five = three + five;

fun double (x : int) : int = 2 * x;

fun max3 (x : int, y : int, z : int) : int =
  if (x > y) andalso (x > z) then x
  else if y > z then y
  else z;

fun factorial (0 : int) : int = 1
  | factorial n = n * factorial (n - 1);

fun gcd (m : int, n : int) : int =
  if m = n then n
  else if m > n then gcd (m - n, n)
  else gcd (m, n - m);

(* 2. Tuples *)
val t1 = (1, 2, 3);
val t2 = (4, (5.0, 6));
val t3 = (7, 8.0, "nine");

(* 3. Lists & Pattern Matching *)
fun concat ([], y) = y
  | concat (x :: xs, y) = x :: concat (xs, y);

fun list_length [] = 0
  | list_length (_ :: xs) = 1 + list_length xs;

fun doubleall [] = []
  | doubleall (x :: xs) = (2 * x) :: doubleall xs;

fun reverse_list [] = []
  | reverse_list (x :: xs) = reverse_list xs @ [x];

(* 4. Higher-Order & Curried Functions *)
fun apply_fn (_, []) = []
  | apply_fn (f, x :: xs) = f x :: apply_fn (f, xs);

fun square (x : int) : int = x * x;

fun exp_curried (x : int) (0 : int) : int = 1
  | exp_curried x y = x * exp_curried x (y - 1);

val powers_of_3 = exp_curried 3;
val powers_of_10 = exp_curried 10;

(* 5. User-Defined Datatypes (Peano Natural Numbers) *)
datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
  | plus n (Suc p) = Suc (plus n p);

fun times _ Zero = Zero
  | times n (Suc p) = plus (times n p) n;

fun natint Zero = 0
  | natint (Suc n) = natint n + 1;

fun intnat 0 = Zero
  | intnat n = Suc (intnat (n - 1));

(* 6. Binary Trees, Accessors, Lookup & Traversals *)
datatype 'a BinaryTree =
    btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun left_subtree btempty = btempty
  | left_subtree (bt (_, left, _)) = left;

fun right_subtree btempty = btempty
  | right_subtree (bt (_, _, right)) = right;

exception label_has_nil_argument;

fun label btempty = raise label_has_nil_argument
  | label (bt (value, _, _)) = value;

fun lookup (btempty, _) = false
  | lookup (bt (root : int, left, right), x : int) =
      if x = root then true
      else if x <= root then lookup (left, x)
      else lookup (right, x);

fun inorder btempty = []
  | inorder (bt (root, left, right)) =
      inorder left @ (root :: inorder right);

fun preorder btempty = []
  | preorder (bt (root, left, right)) =
      root :: (preorder left @ preorder right);

fun postorder btempty = []
  | postorder (bt (root, left, right)) =
      postorder left @ postorder right @ [root];

(* Sample Binary Trees from Slides *)
val Tree = bt (2, btempty,
              bt (3, btempty,
                  bt (7, bt (6, bt (5, btempty, btempty), btempty),
                      bt (8, btempty, btempty))));

val Tree1 = bt (3, btempty, btempty);
val Tree2 = bt (5, bt (1, btempty, btempty), btempty);
val Tree3 = bt (7, bt (4, btempty, btempty), bt (12, btempty, btempty));

val Tree4 = bt ("*",
               bt ("/",
                   bt ("-", bt ("7", btempty, btempty), bt ("a", btempty, btempty)),
                   bt ("5", btempty, btempty)),
               bt ("exp",
                   bt ("+", bt ("a", btempty, btempty), bt ("b", btempty, btempty)),
                   bt ("3", btempty, btempty)));

val Expression = bt ("+",
                     bt ("*",
                         bt ("+", bt ("2", btempty, btempty), bt ("5", btempty, btempty)),
                         bt ("*", bt ("3", btempty, btempty), bt ("4", btempty, btempty))),
                     bt ("*", bt ("1", btempty, btempty), bt ("6", btempty, btempty)));