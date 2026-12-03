import Lean

namespace Lecture02

inductive Term where
  | I
  | K
  | S
  | iota
  | atom (name : String)
  | app (left right : Term)

-- ski[ ... ] の中では、講義と同じく空白で適用を表す。
declare_syntax_cat combinatorTerm
syntax ident : combinatorTerm
syntax "(" combinatorTerm ")" : combinatorTerm
syntax "{" term "}" : combinatorTerm
syntax:70 combinatorTerm:70 ppSpace combinatorTerm:71 : combinatorTerm
local syntax "ski[" combinatorTerm "]" : term

local macro_rules
  | `(ski[($t:combinatorTerm)]) => `(ski[$t])
  | `(ski[{$t:term}]) => pure t
  | `(ski[$f:combinatorTerm $x:combinatorTerm]) => `(Term.app ski[$f] ski[$x])
  | `(ski[$x:ident]) =>
    match x.getId.toString with
    | "I" => `(Term.I)
    | "K" => `(Term.K)
    | "S" => `(Term.S)
    | "ι" => `(Term.iota)
    | name => `(Term.atom $(Lean.quote name))

def showTerm : Term → String
  | .I => "I"
  | .K => "K"
  | .S => "S"
  | .iota => "ι"
  | .atom name => name
  | .app left right =>
    let rightText := match right with
      | .app .. => "(" ++ showTerm right ++ ")"
      | _ => showTerm right
    showTerm left ++ " " ++ rightText

-- 第2回のI、K、S、ιの簡約規則。たとえば I x → x の結果を some x で返す。
def contract : Term → Option Term
  | ski[I {x}] => some x
  | ski[K {x} {_}] => some x
  | ski[S {x} {y} {z}] => some ski[{x} {z} ({y} {z})]
  | ski[ι {x}] => some ski[{x} S K]
  | _ => none

-- 一手で進める候補を、項全体、左の部分項、右の部分項の順に並べる。
def nextTerms (term : Term) : List Term :=
  (contract term).toList ++
    match term with
    | .app left right =>
      (nextTerms left).map (fun t => .app t right) ++
      (nextTerms right).map (fun t => .app left t)
    | _ => []

def oneStep (term : Term) : List String := (nextTerms term).map showTerm

-- 各手で最初の候補を選ぶ。上限に達した時点で簡約できる場合は表示する。
def reductionTrace (limit : Nat) (term : Term) : String :=
  String.intercalate "\n" (showTerm term :: follow limit term)
where
  follow : Nat → Term → List String
    | limit, current =>
      match nextTerms current, limit with
      | [], _ => []
      | _ :: _, 0 => ["簡約回数の上限に達した"]
      | next :: _, n + 1 => ("→ " ++ showTerm next) :: follow n next

-- 講義で定義したイオタだけの項
def A : Term := ski[ι ι]
def B : Term := ski[ι {A}]
def C : Term := ski[ι {B}]
def D : Term := ski[ι {C}]

-- 例題。出力は ["a"]。
#eval oneStep ski[I a]

-- スライドの演習で使うコマンドをここに追加する。

end Lecture02
