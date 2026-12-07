import Std

-- 3.1 手計算の再確認
def copies : (n : Nat) → Nat → Vector Nat n :=
  fun n x => Vector.replicate n x

#check (copies 3 : Nat → Vector Nat 3)
#check (copies 3 7 : Vector Nat 3)
#eval (copies 3 7).toArray  -- #[7, 7, 7]

-- 第1成分の値が第2成分の型を決める。
def packCopies : Nat → Nat → (Σ n : Nat, Vector Nat n) :=
  fun n x => ⟨n, copies n x⟩

#eval (packCopies 3 7).1  -- 3
#eval (packCopies 3 7).2.toArray  -- #[7, 7, 7]

-- 3.2 長さの合計と添字の範囲
def appendCopies (n m x y : Nat) : Vector Nat (n + m) :=
  (copies n x).append (copies m y)

def both := appendCopies 2 3 7 9

#check (both : Vector Nat 5)
#eval both.toArray  -- #[7, 7, 9, 9, 9]
#eval both.get ⟨2, by decide⟩  -- 9

-- 3.3 命題を型にした関数
theorem copiesLength (n x : Nat) : (copies n x).toArray.size = n :=
  (copies n x).size_toArray

#check (copiesLength 3 7 : (copies 3 7).toArray.size = 3)

example : (copies 3 7).toArray.size = 3 := rfl

-- 一行ずつ試し、確認後にコメントへ戻す。
-- #check (copies 3 7 : Vector Nat 2)
-- #eval both.get ⟨5, by decide⟩
