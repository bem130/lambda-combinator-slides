import Lean

namespace Lecture04

inductive Term where
  | var (name : String)
  | lam (name : String) (body : Term)
  | app (left right : Term)

-- lc[ ... ] は講義と同じ記法からλ項を表すデータを作る。
-- { ... } には定義済みのλ項を入れられる。
declare_syntax_cat lectureLambdaTerm
syntax ident : lectureLambdaTerm
syntax "(" lectureLambdaTerm ")" : lectureLambdaTerm
syntax "{" term "}" : lectureLambdaTerm
syntax:10 "λ " ident ". " lectureLambdaTerm:10 : lectureLambdaTerm
syntax:70 lectureLambdaTerm:70 ppSpace lectureLambdaTerm:71 : lectureLambdaTerm
local syntax "lc[" lectureLambdaTerm "]" : term

local macro_rules
  | `(lc[($t:lectureLambdaTerm)]) => `(lc[$t])
  | `(lc[{$t:term}]) => pure t
  | `(lc[λ $x:ident. $t:lectureLambdaTerm]) =>
    `(Term.lam $(Lean.quote x.getId.toString) lc[$t])
  | `(lc[$f:lectureLambdaTerm $x:lectureLambdaTerm]) => `(Term.app lc[$f] lc[$x])
  | `(lc[$x:ident]) => `(Term.var $(Lean.quote x.getId.toString))

def Term.isFree (name : String) : Term → Bool
  | .var x => x == name
  | .lam x body => x != name && body.isFree name
  | .app left right => left.isFree name || right.isFree name

def Term.names : Term → List String
  | .var x => [x]
  | .lam x body => x :: body.names
  | .app left right => left.names ++ right.names

-- 自由変数が捕獲されるときだけ、束縛変数に使っていない名前を選ぶ。
def substitute (body : Term) (name : String) (argument : Term) : Term :=
  go body [] (body.names ++ argument.names)
where
  go : Term → List (String × String) → List String → Term
    | .var x, bindings, _ =>
      match bindings.find? (fun binding => binding.1 == x) with
      | some (_, renamed) => .var renamed
      | none => if x == name then argument else .var x
    | .lam x body, bindings, used =>
      let captures := x != name && argument.isFree x && body.isFree name &&
        !(bindings.any (fun binding => binding.1 == name))
      let renamed := if captures then
        "v" ++ String.ofList (List.replicate (used.foldl (fun n s => max n s.length) 0) '_')
      else x
      .lam renamed (go body ((x, renamed) :: bindings) (renamed :: used))
    | .app left right, bindings, used =>
      .app (go left bindings used) (go right bindings used)

def normalStep : Term → Option Term
  | .app (.lam x body) arg => some (substitute body x arg)
  | .app left right =>
    match normalStep left with
    | some next => some (.app next right)
    | none => (normalStep right).map (Term.app left)
  | .lam x body => (normalStep body).map (Term.lam x)
  | .var _ => none

-- 閉じた項を対象とする。関数側、引数側の順に値にし、抽象の本体には入らない。
def valueStep : Term → Option Term
  | .app (.lam x body) arg@(.lam _ _) => some (substitute body x arg)
  | .app left@(.lam _ _) right => (valueStep right).map (Term.app left)
  | .app left right => (valueStep left).map (fun next => .app next right)
  | _ => none

def showTerm : Term → String
  | .var x => x
  | .lam x body => "λ " ++ x ++ ". " ++ showTerm body
  | .app left right =>
    let leftText := match left with
      | .lam .. => "(" ++ showTerm left ++ ")"
      | _ => showTerm left
    let rightText := match right with
      | .var _ => showTerm right
      | _ => "(" ++ showTerm right ++ ")"
    leftText ++ " " ++ rightText

def reductionTrace (step : Term → Option Term) (limit : Nat) (term : Term) : String :=
  String.intercalate "\n" (showTerm term :: follow limit term)
where
  follow : Nat → Term → List String
    | limit, current =>
      match step current, limit with
      | none, _ => []
      | some _, 0 => ["簡約回数の上限に達した"]
      | some next, n + 1 => ("→ " ++ showTerm next) :: follow n next

def normalize (limit : Nat) (term : Term) : Option Term :=
  match normalStep term, limit with
  | none, _ => some term
  | some _, 0 => none
  | some next, n + 1 => normalize n next

def toNat : Term → Option Nat
  | .lam f (.lam x body) => count f x body
  | _ => none
where
  count (f x : String) : Term → Option Nat
    | .var y => if x == y then some 0 else none
    | .app (.var g) rest => if f == g && f != x then (count f x rest).map Nat.succ else none
    | _ => none

def evalNat (limit : Nat) (term : Term) : IO Unit :=
  match normalize limit term with
  | none => IO.println "簡約回数の上限に達した"
  | some result =>
    match toNat result with
    | some n => IO.println n
    | none => IO.println "正規形をチャーチ数として読めない"

-- 講義のΩと、引数Ωを捨てる演習の項。
def OMEGA := lc[(λ x. x x) (λ x. x x)]
def discard := lc[(λ x. λ u. u) {OMEGA}]

def Y := lc[λ f. (λ x. f (x x)) (λ x. f (x x))]
def ZERO := lc[λ f. λ x. x]
def ONE := lc[λ f. λ x. f x]
def TWO := lc[λ f. λ x. f (f x)]
def THREE := lc[λ f. λ x. f (f (f x))]
def FOUR := lc[λ f. λ x. f (f (f (f x)))]
def FIVE := lc[λ f. λ x. f (f (f (f (f x))))]

def SUCC := lc[λ n. λ f. λ x. f (n f x)]
def ADD := lc[λ m. λ n. λ f. λ x. m f (n f x)]
def MUL := lc[λ m. λ n. λ f. m (n f)]

def TRUE := lc[λ x. λ y. x]
def FALSE := lc[λ x. λ y. y]
def IF := lc[λ b. λ t. λ f. b t f]
def ISZERO := lc[λ n. n (λ u. {FALSE}) {TRUE}]
def PAIR := lc[λ a. λ b. λ k. k a b]
def FST := lc[λ p. p {TRUE}]
def SND := lc[λ p. p {FALSE}]
def STEP := lc[λ p. {PAIR} ({SND} p) ({SUCC} ({SND} p))]
def START := lc[{PAIR} {ZERO} {ZERO}]
def PRED := lc[λ n. {FST} (n {STEP} {START})]

-- factorialBody は講義の F_fac。階乗 FAC は Y F_fac と定義する。
def factorialBody :=
  lc[λ r. λ n. {IF} ({ISZERO} n) {ONE} ({MUL} n (r ({PRED} n)))]
def FAC := lc[{Y} {factorialBody}]

-- 講義では p := PRED n と略記する。コードでは p を次の分岐の引数にする。
def fibPositive :=
  lc[λ r. λ p. {IF} ({ISZERO} p) {ONE} ({ADD} (r p) (r ({PRED} p)))]
def fibBody :=
  lc[λ r. λ n. {IF} ({ISZERO} n) {ZERO} ({fibPositive} r ({PRED} n))]
def FIB := lc[{Y} {fibBody}]

-- 例題。1手で λ u. u になる。
#eval IO.println (reductionTrace normalStep 1 lc[(λ x. x) (λ u. u)])

-- スライドの演習で使うコマンドをここに追加する。

end Lecture04
