import Std

namespace TypedLecture01

-- 仮引数の型を括弧の中に書く。Nat は自然数の型を表す。
def identity : Nat → Nat :=
  fun (x : Nat) => x

def first : Nat → Bool → Nat :=
  fun (x : Nat) => fun (_y : Bool) => x

-- 例題と演習3.1。式を実行せず、まず結果の型を予想する。
#check (fun (x : Nat) => x)
#check (first 3)
#check (first 3 true)
#eval first 3 true

-- 演習3.2。同じ関数を二度適用する。
def twice : (Nat → Nat) → Nat → Nat :=
  fun (f : Nat → Nat) => fun (x : Nat) => f (f x)

def addOne : Nat → Nat :=
  fun (x : Nat) => x + 1

#check (twice : (Nat → Nat) → Nat → Nat)
#check (twice addOne)
#check (twice addOne 3)
#eval twice addOne 3

-- 演習1.4。部分適用の結果は真偽値を受け取る。
#check (first 3 false)
-- #check (first 3 (4 : Nat))

-- 自己適用の確認。次の1行の先頭の「-- 」を外し、エラーを確認したら戻す。
-- #check (fun x => x x)

-- 3.4 関数合成を定義し、結果を確かめる。
-- def composeNat : (Nat → Nat) → (Nat → Nat) → Nat → Nat :=
--   fun f g x => ?_
-- #eval composeNat addOne (twice addOne) 3

end TypedLecture01
