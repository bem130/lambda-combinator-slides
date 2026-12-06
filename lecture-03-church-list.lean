namespace Lecture03

-- 講義の記法 λ x. M を Lean の fun x => M に展開する。
local macro "λ " x:ident ". " body:term : term => `(fun $x => $body)

abbrev ChurchNat := ∀ {α : Type}, (α → α) → α → α

def zero  : ChurchNat := λ _f. λ x. x
def one   : ChurchNat := λ f. λ x. f x
def two   : ChurchNat := λ f. λ x. f (f x)
def three : ChurchNat := λ f. λ x. f (f (f x))

def succ : ChurchNat → ChurchNat :=
  λ n. λ f. λ x. f (n f x)

def add : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. λ x. m f (n f x)

-- 要素はチャーチ数。畳み込みの結果にもチャーチ数を使える。
abbrev ChurchList := ∀ {β : Type 1}, (ChurchNat → β → β) → β → β

-- NIL、CONS、SUMの右辺は講義のλ項に対応する。_c は使わない引数 c。
def nil : ChurchList :=
  λ _c. λ z. z

def cons : ChurchNat → ChurchList → ChurchList :=
  λ h. λ t. λ c. λ z. c h (t c z)

def sum : ChurchList → ChurchNat :=
  λ l. l add zero

-- 講義の cons (g h) t を c と z で畳み込むと c (g h) (t c z) になる。
-- ここでは r を残りの畳み込み結果として受け取る。
-- ChurchListはType 2に属するため、Type 1の畳み込み結果には指定できない。
-- 変換と畳み込みを融合し、畳み込み先をβのままにする。
def map : (ChurchNat → ChurchNat) → ChurchList → ChurchList :=
  λ g. λ l. λ c. λ z. l (λ h. λ r. c (g h) r) z

def toNat : ChurchNat → Nat :=
  λ n. n (λ k. k + 1) 0

def toNatList : ChurchList → List Nat :=
  λ l. List.map toNat (l List.cons ([] : List ChurchNat))

-- 講義で使ったリスト [1, 2]
def xs : ChurchList := cons one (cons two nil)

-- 例題。出力は [1, 2]。
#eval toNatList xs

-- スライドの演習で使うコマンドをここに追加する。

end Lecture03
