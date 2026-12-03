namespace Lecture01

-- 講義の記法 λ x. M を Lean の fun x => M に展開する。
local macro "λ " x:ident ". " body:term : term => `(fun $x => $body)

abbrev ChurchNat := ∀ {α : Type}, (α → α) → α → α

-- 第1回の 0̅、1̅、2̅、3̅
def zero  : ChurchNat := λ _f. λ x. x
def one   : ChurchNat := λ f. λ x. f x
def two   : ChurchNat := λ f. λ x. f (f x)
def three : ChurchNat := λ f. λ x. f (f (f x))

-- 第1回の ADD と MUL
def add : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. λ x. m f (n f x)

def mul : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. m (n f)

def succ : ChurchNat → ChurchNat :=
  λ n. λ f. λ x. f (n f x)

def fromNat : Nat → ChurchNat
  | 0 => zero
  | k + 1 => succ (fromNat k)

def toNat : ChurchNat → Nat :=
  λ n. n (λ k. k + 1) 0

-- 例題。結果は 2。
#eval toNat two

-- スライドの演習で使うコマンドをここに追加する。

end Lecture01
