---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 型付きλ計算編 第3回　精緻型と述語
description: 値の条件を述語で表し、条件を満たす根拠を型検査で確かめる。
url: https://bem130.github.io/lambda-combinator-slides/typed/lecture-03.html
image: https://bem130.github.io/lambda-combinator-slides/typed/lecture-03-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 型を述語で絞る

型付きλ計算編　第3回　精緻型と述語

値の条件を述語で表し、条件を満たす根拠を型検査で確かめる。

<!--
進行:
前回は非零整数の型を仮定した。今回は、その型に値を入れるために何を示すかを考える。
-->

---

# 第2回の復習

非零整数は、整数が必要な場所で使える。

$$\mathrm{NonZero}<:\mathbb Z$$

第2回ではこの関係を使い、関数を置き換えられる向きを調べた。今回は、$\mathrm{NonZero}$の中身を条件$x\ne0$で定める。

---

# 第3回の見通し

<div class="split">
<div>

## 今回理解したい点

- 述語を使って、型に属する値の範囲を定める
- 述語の含意から精緻型の部分型関係を導く
- Leanで値に証明を添え、非零を要求する関数に渡す

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 述語による値の制限
2. 含意と型検査
3. Leanでの確認

</aside>
</div>

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第1章</p>

# 述語による値の制限

- 1.1 述語と精緻型
- 1.2 値の所属判定

---

<!-- header: "型付きλ計算編 第3回 › 1. 述語による値の制限 › 1.1 述語と精緻型" -->

# <span class="slide-kind">講義</span>値についての述語

$P(x)$は、値$x$についての命題を表す。このように$x$を受け取って命題を返すものを**述語**と呼ぶ。

$$
P(x)\equiv (x>0),\qquad Q(x)\equiv (x\ne0)
$$

$P(3)$は真である。$P(-2)$は偽だが、$Q(-2)$は真である。

<!--
補足:
命題には真偽がある。Leanでは整数についての述語をInt → Propと書く。

用語:
- 述語 = predicate /ˈprɛdɪkət/
- 命題 = proposition /ˌprɑpəˈzɪʃən/
-->

---

# <span class="slide-kind">講義</span>精緻型の定義

$T$型の値のうち、述語$P$を満たすものに絞った型を**精緻型**と呼ぶ。

$$
\begin{aligned}
\mathrm{Pos}&\mathrel{:=}\{x:\mathbb Z\mid x>0\}\\
\mathrm{NonZero}&\mathrel{:=}\{x:\mathbb Z\mid x\ne0\}
\end{aligned}
$$

一般に$\{x:T\mid P(x)\}$と書く。値をこの型で使うには、値が$T$型を持ち、かつ$P(x)$が成り立つ必要がある。

<!--
用語:
- 精緻型 = refinement type /rɪˈfaɪnmənt taɪp/
-->

---

<!-- header: "型付きλ計算編 第3回 › 1. 述語による値の制限 › 1.2 値の所属判定" -->

# <span class="slide-kind exercise">演習 1.2</span>値の所属判定

$-2$、$0$、$3$をそれぞれ$\mathrm{Pos}$と$\mathrm{NonZero}$の値として使えるか。

各欄に可否を書き、その判断に使った不等式または等式を示せ。

| 値 | $\mathrm{Pos}$ | $\mathrm{NonZero}$ |
|---|---|---|
| $-2$ |  |  |
| $0$ |  |  |
| $3$ |  |  |

---

# <span class="slide-kind answer">解答 1.2</span>値の所属判定

| 値 | $\mathrm{Pos}$ | $\mathrm{NonZero}$ |
|---|---|---|
| $-2$ | 不可（$-2<0$） | 可（$-2\ne0$） |
| $0$ | 不可（$0=0$） | 不可（$0=0$） |
| $3$ | 可（$3>0$） | 可（$3\ne0$） |

$-2$は$\mathrm{NonZero}$に属し、$\mathrm{Pos}$には属さない。この値は、次の部分型判定で逆向きの反例になる。

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第2章</p>

# 含意と型検査

- 2.1 含意による部分型判定
- 2.2 含意の連鎖と判定
- 2.3 分岐と精緻化した結果

---

<!-- header: "型付きλ計算編 第3回 › 2. 含意と型検査 › 2.1 含意による部分型判定" -->

# <span class="slide-kind">講義</span>述語の含意と部分型

同じ基礎型$T$について、$P$を満たす値が必ず$Q$も満たすなら、$P$で絞った値を$Q$で絞った値として使える。

$$
\frac{\forall x:T,\ P(x)\Rightarrow Q(x)}
     {\{x:T\mid P(x)\}<:\{x:T\mid Q(x)\}}
$$

上段の$\forall x:T$は「$T$型のすべての$x$について」を表す。

<!--
用語:
- 含意 = implication /ˌɪmpləˈkeɪʃən/
- 全称量化 = universal quantification /ˌjuːnəˈvɝsəl ˌkwɑntəfəˈkeɪʃən/
-->

---

# <span class="slide-kind exercise">演習 2.1</span>正と非零の部分型関係

次の二つの向きについて、必要な含意を整数$x$で書け。

$$
\mathrm{Pos}<:\mathrm{NonZero}
\qquad
\mathrm{NonZero}<:\mathrm{Pos}
$$

それぞれ、成り立つ理由か、成り立たないことを示す反例を挙げよ。

---

# <span class="slide-kind answer">解答 2.1</span>正と非零の部分型関係

**正から非零**　$x>0$なら$x=0$ではあり得ない。したがって$x\ne0$であり、$\mathrm{Pos}<:\mathrm{NonZero}$が成り立つ。

$$\forall x:\mathbb Z,\ x>0\Rightarrow x\ne0$$

**非零から正**　$x=-2$では$x\ne0$だが$x>0$ではない。逆向きの含意は成り立たない。

---

<!-- header: "型付きλ計算編 第3回 › 2. 含意と型検査 › 2.2 含意の連鎖と判定" -->

# <span class="slide-kind exercise">演習 2.2</span>二段の部分型判定

次の型の値を、$\mathrm{Pos}$を経由して$\mathrm{NonZero}$として使いたい。

$$
\mathrm{AtLeastTwo}\mathrel{:=}\{x:\mathbb Z\mid x\ge2\}
$$

1. $\mathrm{AtLeastTwo}<:\mathrm{Pos}$に必要な含意を書け。
2. $\mathrm{AtLeastTwo}<:\mathrm{NonZero}$を、第2回の推移律を使って導け。
3. $\mathrm{Pos}<:\mathrm{AtLeastTwo}$は成り立つか。

---

# <span class="slide-kind answer">解答 2.2</span>二段の部分型判定

1. $x\ge2$なら$x>0$であり、$\mathrm{AtLeastTwo}<:\mathrm{Pos}$が成り立つ。
2. $\mathrm{Pos}<:\mathrm{NonZero}$と合わせて、推移律を使う。

$$
\frac{\mathrm{AtLeastTwo}<:\mathrm{Pos}\qquad
      \mathrm{Pos}<:\mathrm{NonZero}}
     {\mathrm{AtLeastTwo}<:\mathrm{NonZero}}
$$

3. $1$は正だが$2$以上ではない。逆向きは成り立たない。

---

# <span class="slide-kind">講義</span>含意の自動判定

自動判定を行う精緻型の処理系では、型を使う箇所で、どの述語の含意が必要かを組み立てる。

たとえば$\mathrm{Pos}$から$\mathrm{NonZero}$への置換では、次の条件の妥当性を調べる。

$$\forall x:\mathbb Z,\ x>0\Rightarrow x\ne0$$

Liquid Haskellでは、扱える論理の範囲でこの種の条件を**SMTソルバ**に渡す。

<!--
補足:
SMTソルバは、整数の演算など所定の理論の下で、条件を同時に満たす値があるかを調べる。この例ならx > 0とx = 0を同時に満たす整数がないことを調べられる。

参考:
- Vazou et al., Refinement Types for Haskell. https://simon.peytonjones.org/refinement-types-for-haskell/
-->

---

# <span class="slide-kind">講義</span>自動判定が使える条件

SMTソルバに渡すには、条件を処理系が扱う論理で書く必要がある。たとえば整数の大小と加減算を使う次の含意は、自動判定の対象になる。

$$ x\ge2 \ \Longrightarrow\ x-1>0 $$

任意の再帰関数の性質まで、いつでも同じ方法で自動判定できるわけではない。Leanでは、必要な命題を証明として与えられる。よく使う論理と演算には、その範囲で使える自動化もある。

<!--
補足:
たとえば線形整数算術では変数同士の積は扱わない。Liquid Haskellの実際の推論や対応理論の詳細はここでは扱わず、検証条件を自動判定する範囲と、証明を与える方式の違いに絞る。
-->

---

# <span class="slide-kind">講義</span>Leanでの値と証明

Leanの部分型は、値とその値が条件を満たす証明を組にする。数式の縦線に当たる区切りは、Leanでは`//`と書く。

```lean
abbrev Pos := {x : Int // x > 0}
abbrev NonZero := {x : Int // x ≠ 0}
```

`x : Pos`のとき、`x.val`は整数、`x.property`はその整数が正であることの証明である。

変換では値を保ち、正である証明から非零の証明を作る。

<!--
補足:
LeanのSubtypeは、条件付きの値を表す型である。述語間に含意があっても、この二つの型の間の変換は既定で挿入されない。演習では変換を関数として書く。

参考:
- The Lean Language Reference, Subtypes. https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/
-->

---

<!-- header: "型付きλ計算編 第3回 › 2. 含意と型検査 › 2.3 分岐と精緻化した結果" -->

# <span class="slide-kind">講義</span>条件分岐で増える仮定

変数$d:\mathbb Z$を受け取った時点では、$d\ne0$かどうかは分からない。$d\ne0$で分岐すると、各分岐の文脈に次の仮定が増える。

| 分岐 | 使える仮定 |
|---|---|
| 条件が成り立つ側 | $h:d\ne0$ |
| 条件が成り立たない側 | $h:\neg(d\ne0)$ |

成り立つ側では、$(d,h)$を非零整数として組み立てられる。成り立たない側では、商の代わりに結果がないことを返せる。

---

# <span class="slide-kind exercise">演習 2.3</span>分岐ごとの根拠

<div class="split wide-target">
<div>

任意の整数$d$を受け取り、$d\ne0$なら$6$を$d$で割り、そうでなければ結果なしを返す関数を考える。

1. どちらの分岐で$d$を非零整数として渡せるか。
2. 入力が$3$と$0$の場合、どの結果を返すか。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

非零整数には値$d$と証明$d\ne0$が必要。

真の分岐だけで仮定$h:d\ne0$を使える。

</aside>
</div>

---

# <span class="slide-kind answer">解答 2.3</span>分岐ごとの根拠

<div class="steps compact">
<div class="step">

<span class="arrow">1</span>

$d:\mathbb Z$

<span class="note">関数に入った時点の文脈</span>

</div>
<div class="step">

<span class="arrow">2</span>

$d:\mathbb Z,\quad h:d\ne0$

<span class="note">真の分岐で仮定が増える</span>

</div>
<div class="step">

<span class="arrow">3</span>

$(d,h):\mathrm{NonZero}$

<span class="note">値と証明を組にして割り算へ渡す</span>

</div>
</div>

$d=3$では商$2$を返す。$d=0$は偽の分岐に進み、結果なしを返す。

---

# <span class="slide-kind">講義</span>入力に応じた結果の条件

結果の述語は、引数$x$を参照できる。次の型は「返す整数は、受け取った整数より大きい」という仕様である。

$$ (x:\mathbb Z)\to\{y:\mathbb Z\mid x<y\} $$

$y=x+1$とすれば、整数$x$ごとに$x<x+1$を示せる。たとえば$x=-2$の結果は$-1$である。必要な条件は「$x$より大きい」であり、「正である」まで要求していない。

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第3章</p>

# Leanでの確認

- 3.1 値に証明を添える
- 3.2 変換の合成
- 3.3 非零の確認
- 3.4 結果の条件

---

<!-- header: "型付きλ計算編 第3回 › 3. Leanでの確認 › 3.1 値に証明を添える" -->

# <span class="slide-kind">Lean 導入</span>値と証明の記法

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Ftyped%2Flecture-03-refinements.lean)。

```lean
def posThree : Pos := ⟨3, by decide⟩
```

`⟨値, 証明⟩`の形で書く。`by decide`は、ここでは具体的な整数についての命題`3 > 0`を判定し、成り立つことの証明を作る。

`posToNonZero`の定義では、任意の整数について示した含意を使う。

---

# <span class="slide-kind exercise">Lean 演習 3.1</span>値に証明を添える

手計算で$3>0$から$3\ne0$を得た。Leanでは`posToNonZero`がこれに対応する。

```lean
#eval (posToNonZero posThree).val
#eval divideSix (posToNonZero posThree)
```

二つの結果を予想してからLeanで確かめよ。ファイル末尾の`zeroAsNonZero`と`negativeAsPos`を一行ずつ有効にし、どの証明が要求されるか確認せよ。

---

# <span class="slide-kind answer">Lean 解答 3.1</span>値に証明を添える

変換後も値は`3`である。`divideSix`に渡すと商は`2`になる。

- `zeroAsNonZero`には`0 ≠ 0`の証明が必要になる。
- `negativeAsPos`には`(-2 : Int) > 0`の証明が必要になる。

どちらも偽なので、定義は通らない。確認後は行頭の`--`を戻せ。

Leanの整数除算では`(6 : Int) / 4`は商の`1`を返し、`(6 : Int) / 0`は仕様により`0`を返す。`divideSix`では除数の型を`NonZero`に制限している。

<!--
補足:
LeanのIntの / はユークリッド除法の商を返す。除数が非零なら、余りは0以上で除数の絶対値より小さい。divideSixの呼び出し側は非零の証明を与える。

参考:
- The Lean Language Reference, Integers. https://lean-lang.org/doc/reference/latest/Basic-Types/Integers/
-->

---

<!-- header: "型付きλ計算編 第3回 › 3. Leanでの確認 › 3.2 変換の合成" -->

# <span class="slide-kind exercise">Lean 演習 3.2</span>変換の合成

`four`は、値が$4$で述語$x\ge2$を満たす。演習2.2の二段の変換を使い、非零を要求する割り算に渡す。

```lean
#eval divideChecked 20 (posToNonZero (atLeastTwoToPos four))
```

二つの変換で使う含意を書き、商を予想せよ。次に、`twenty`を渡して$100$を割る式を作り、Leanで確かめよ。

---

# <span class="slide-kind answer">Lean 解答 3.2</span>変換の合成

$x\ge2$なら$x>0$であり、$x>0$なら$x\ne0$である。二段の変換を通して、整数の値は保たれる。

```lean
#eval divideChecked 20 (posToNonZero (atLeastTwoToPos four))
#eval divideChecked 100 (posToNonZero (atLeastTwoToPos twenty))
```

どちらも商は`5`である。`posThree`に`NonZero`を直接注釈した行も試し、明示した変換と比較せよ。

---

<!-- header: "型付きλ計算編 第3回 › 3. Leanでの確認 › 3.3 非零の確認" -->

# <span class="slide-kind exercise">Lean 演習 3.3</span>非零の確認を含む関数

<div class="split wide-target">
<div>

手計算した分岐をLeanで書け。`?_`に入る式を考えよ。

```lean
def tryDivideSix (d : Int) : Option Int :=
  if h : d ≠ 0 then
    ?_
  else
    none
```

入力`3`と`0`の結果を確認せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う記法</h2>

`some v`は結果あり、`none`は結果なし。

`⟨d, h⟩`で非零の値を作れる。

`divideSix : NonZero → Int`

</aside>
</div>

---

# <span class="slide-kind answer">Lean 解答 3.3</span>非零の確認を含む関数

真の分岐では`h : d ≠ 0`が使える。その証明を分岐の中で渡す。

```lean
def tryDivideSix (d : Int) : Option Int :=
  if h : d ≠ 0 then
    some (divideSix ⟨d, h⟩)
  else
    none
```

`tryDivideSix 3`は`some 2`、`tryDivideSix 0`は`none`になる。

`divideSix`は非零整数の範囲で全域である。`tryDivideSix`はすべての整数を受け取り、商がない場合も`none`を返す全域関数である。

---

<!-- header: "型付きλ計算編 第3回 › 3. Leanでの確認 › 3.4 結果の条件" -->

# <span class="slide-kind exercise">Lean 演習 3.4</span>入力より大きい値の構成

<div class="split wide-target">
<div>

返す値と、その値が入力より大きい証明を組にせよ。

```lean
def bump (x : Int) : {y : Int // x < y} :=
  ?_
```

入力`-2`について、結果の値を取り出せ。負の結果を受け入れられる理由も考えよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う記法</h2>

値と証明の組は`⟨値, 証明⟩`。

整数の大小を示すこの例では、`by omega`で証明できる。

</aside>
</div>

---

# <span class="slide-kind answer">Lean 解答 3.4</span>入力より大きい値の構成

値を`x + 1`にすると、要求された条件は`x < x + 1`になる。

```lean
def bump (x : Int) : {y : Int // x < y} :=
  ⟨x + 1, by omega⟩

#eval (bump (-2)).val
```

結果は`-1`。`-2 < -1`なので、型が指定した条件を満たす。

---

<!-- header: "型付きλ計算編 第3回 › まとめ" -->

# 第3回のまとめ

1. **述語による値の制限**　正と非零の条件を型に書いた。
2. **含意と型検査**　正なら非零であることから、部分型の向きを求めた。
3. **Leanでの確認**　値に証明を添え、分岐の仮定から非零を示した。入力に応じた結果の条件も型に書いた。

次回は、組の第2成分の型や、関数の結果の型が値に依存する場合を考える。
