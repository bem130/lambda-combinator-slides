namespace Lecture01

-- 講義の記法 λ x. M を Lean の fun x => M に展開する。
local macro "λ " x:ident ". " body:term : term => `(fun $x => $body)

-- {α} は操作 f の入出力と初期値 x に共通する型を表す暗黙の引数。
abbrev ChurchNat := ∀ {α : Type}, (α → α) → α → α

-- 講義の 0̅、1̅、2̅、3̅。_f は本体で使わない引数 f を表す。
def zero  : ChurchNat := λ _f. λ x. x
def one   : ChurchNat := λ f. λ x. f x
def two   : ChurchNat := λ f. λ x. f (f x)
def three : ChurchNat := λ f. λ x. f (f (f x))

-- ADDとMULの右辺は講義と同じλ項。宣言には引数と結果の型を添える。
def add : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. λ x. m f (n f x)

def mul : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. m (n f)

def succ : ChurchNat → ChurchNat :=
  λ n. λ f. λ x. f (n f x)

def fromNat : Nat → ChurchNat
  | 0 => zero
  | k + 1 => succ (fromNat k)

-- 1を足す関数と初期値0を渡し、適用回数をLeanの自然数として読む。
def toNat : ChurchNat → Nat :=
  λ n. n (λ k. k + 1) 0

-- 例題。結果は 2。
#eval toNat two

-- スライドの演習で使うコマンドをここに追加する。

end Lecture01
