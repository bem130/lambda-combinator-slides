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

# 型とは何か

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
- 2.2 判定の手順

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

<!-- header: "型付きλ計算編 第3回 › 2. 含意と型検査 › 2.2 判定の手順" -->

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

# <span class="slide-kind">講義</span>Leanでの値と証明

Leanでは、値とその値についての証明を一緒に持つ型を使える。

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

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第3章</p>

# Leanでの確認

- 3.1 値に証明を添える
- 3.2 変換の合成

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

---

<!-- header: "型付きλ計算編 第3回 › 3. Leanでの確認 › 3.2 変換の合成" -->

# <span class="slide-kind exercise">Lean 演習 3.2</span>変換の合成

`four`は、値が$4$で述語$x\ge2$を満たす。これを非零を要求する割り算に渡す。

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

<!-- header: "型付きλ計算編 第3回 › まとめ" -->

# 第3回のまとめ

1. **述語による値の制限**　正と非零の条件を型に書いた。
2. **含意と型検査**　正なら非零であることから、部分型の向きを求めた。
3. **Leanでの確認**　値に証明を添え、条件を変換して割り算に渡した。

次回は、組の第2成分の型や、関数の結果の型が値に依存する場合を考える。
