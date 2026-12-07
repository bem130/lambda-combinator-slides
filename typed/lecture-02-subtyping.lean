import Std

namespace TypedLecture02

-- 3.1 手計算の再確認
abbrev NonZero := {x : Int // x ≠ 0}

def addOne : Int → Int := fun x => x + 1

def restrictInput : (Int → Int) → NonZero → Int :=
  fun f x => f x.val

-- 値2と、それが0でないことの証明を組にする。記法は第3回で扱う。
def two : NonZero := ⟨2, by decide⟩

#check (restrictInput addOne : NonZero → Int)
#eval restrictInput addOne two  -- 3

-- xの値を取り出す型強制はLeanが補える。
def addOneOnNonZero : NonZero → Int := fun x => addOne x

#eval addOneOnNonZero two  -- 3

-- 3.2 入力と出力の型を同時に変える
def alwaysTwo : Int → NonZero := fun _ => two

def adapt : (Int → NonZero) → NonZero → Int :=
  fun f x => (f x.val).val

def negativeTwo : NonZero := ⟨-2, by decide⟩

#check (adapt alwaysTwo : NonZero → Int)
#eval adapt alwaysTwo negativeTwo  -- 2

-- 一行ずつ試し、確認後にコメントへ戻す。
-- #check (fun (f : NonZero → Int) => f (0 : Int))
-- #check (alwaysTwo : NonZero → Int)

-- 3.3 hが受け取れる関数をfから作る。
-- def liftInput (h : (NonZero → Int) → Int) (f : Int → Int) : Int :=
--   ?_
-- #eval liftInput (fun g => g two) addOne

end TypedLecture02
