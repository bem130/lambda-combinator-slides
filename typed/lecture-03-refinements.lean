import Std

namespace TypedLecture03

abbrev Pos := {x : Int // x > 0}
abbrev NonZero := {x : Int // x ≠ 0}

-- 3.1 手計算の再確認
def posThree : Pos := ⟨3, by decide⟩
def nzNegTwo : NonZero := ⟨-2, by decide⟩

theorem posImpliesNonZero (x : Int) (h : x > 0) : x ≠ 0 :=
  Int.ne_of_gt h

def posToNonZero : Pos → NonZero :=
  fun x => ⟨x.val, posImpliesNonZero x.val x.property⟩

def divideSix : NonZero → Int := fun d => 6 / d.val

#eval (posToNonZero posThree).val  -- 3
#eval divideSix (posToNonZero posThree)  -- 2
#eval (6 : Int) / 4  -- 1（整数の商）
#eval (6 : Int) / 0  -- 0

-- 3.2 条件の追加と合成
abbrev AtLeastTwo := {x : Int // x ≥ 2}

theorem atLeastTwoImpliesPos (x : Int) (h : x ≥ 2) : x > 0 :=
  Int.lt_of_lt_of_le (by decide : (0 : Int) < 2) h

def atLeastTwoToPos : AtLeastTwo → Pos :=
  fun x => ⟨x.val, atLeastTwoImpliesPos x.val x.property⟩

def four : AtLeastTwo := ⟨4, by decide⟩
def twenty : AtLeastTwo := ⟨20, by decide⟩
def divideChecked : Int → NonZero → Int := fun n d => n / d.val

#eval divideChecked 20 (posToNonZero (atLeastTwoToPos four))  -- 5
#eval divideChecked 100 (posToNonZero (atLeastTwoToPos twenty))  -- 5

-- 一行ずつ試し、確認後にコメントへ戻す。
-- def zeroAsNonZero : NonZero := ⟨0, by decide⟩
-- def negativeAsPos : Pos := ⟨-2, by decide⟩
-- #check (posThree : NonZero)

-- 3.3 真の分岐で得た証明hを使う。
-- def tryDivideSix (d : Int) : Option Int :=
--   if h : d ≠ 0 then
--     ?_
--   else
--     none
-- #eval tryDivideSix 3
-- #eval tryDivideSix 0

-- 3.4 入力より大きい値と、その証明を組にする。
-- def bump (x : Int) : {y : Int // x < y} :=
--   ?_
-- #eval (bump (-2)).val

end TypedLecture03
