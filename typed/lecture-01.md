---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 型付きλ計算編 第1回　単純型付きλ計算
description: 無型λ計算で扱った項に型を付け、適用できる条件を確かめる。
url: https://bem130.github.io/lambda-combinator-slides/typed/lecture-01.html
image: https://bem130.github.io/lambda-combinator-slides/typed/lecture-01-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 型とは何か

型付きλ計算編　第1回　単純型付きλ計算

関数が受け取る引数と、返す結果の型を調べる。

<!--
進行:
無型λ計算編で扱った適用を振り返る。関数に渡せる引数を型の規則で調べるところから始める。
-->

---

# 第1回の見通し

<div class="split">
<div>

## 今回理解したい点

- 型の矢印から、引数と結果の型を読む
- 変数・抽象・適用の規則で項の型を導く
- 自己適用に単純型が付かない理由を説明する

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 関数の型
2. 自己適用と停止性
3. Leanでの確認

</aside>
</div>

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第1章</p>

# 関数の型

- 1.1 型と適用
- 1.2 型付けの規則
- 1.3 高階関数の型

---

<!-- header: "型付きλ計算編 第1回 › 1. 関数の型 › 1.1 型と適用" -->

# <span class="slide-kind">講義</span>引数と結果の型

$\mathbb N$を自然数の型、$\mathbb N\to\mathbb N$を「自然数を受け取り、自然数を返す関数」の型とする。

$$
\underbrace{\lambda x:\mathbb N.\,x}_{\mathbb N\to\mathbb N}
\qquad
\underbrace{(\lambda x:\mathbb N.\,x)\,3}_{\mathbb N}
$$

型は、簡約する前の式についても調べられる。この例では式を簡約すると$3$になり、結果も$\mathbb N$に属する。

<!--
補足:
数値3は型の読み方を示す例である。次からは基礎型を表す文字A、Bを用い、変数・抽象・適用の規則で型を判定する。
-->

---

# <span class="slide-kind">講義</span>関数型の右結合

型は、基礎型$A,B,\ldots$と、型を矢印で結んで作る関数型からなる。

$$
A\to B\to C\equiv A\to(B\to C)
$$

最初の引数を渡すと、残りの引数を受け取る関数が返る。式の適用は無型編と同じく左結合である。

$$
f\,a\,b\equiv(f\,a)\,b
$$

---

<!-- header: "型付きλ計算編 第1回 › 1. 関数の型 › 1.2 型付けの規則" -->

# <span class="slide-kind">講義</span>変数・抽象・適用の型

コロンで項と型を区切る。たとえば$x:A$は「$x$の型は$A$」と読む。

使える変数とその型を並べた仮定の一覧を**文脈**と呼ぶ。

| 項の形 | 型の決め方 |
|---|---|
| 変数$x$ | 文脈に$x:A$があれば、$x$の型は$A$。 |
| 抽象$\lambda x:A.\,M$ | $x:A$を仮定して$M:B$なら、抽象の型は$A\to B$。 |
| 適用$M\,N$ | $M:A\to B$かつ$N:A$なら、適用の型は$B$。 |

<!--
用語:
- 基礎型 = base type /beɪs taɪp/
- 関数型 = function type /ˈfʌŋkʃən taɪp/
- 文脈 = context /ˈkɑntɛkst/
-->

---

# <span class="slide-kind exercise">演習 1.2</span>恒等関数と第1引数の選択

次の二つの項に型を付けよ。本体の$x$から調べ、内側の抽象から順に型を書け。

$$
\begin{aligned}
I &\mathrel{:=} \lambda x:A.\,x \\
K &\mathrel{:=} \lambda x:A.\lambda y:B.\,x
\end{aligned}
$$

$a:A$を$K$に渡した直後の項$K\,a$は、どの型になるか。

---

# <span class="slide-kind answer">解答 1.2</span>恒等関数と第1引数の選択

$I$では$x:A$を仮定するので、本体$x$の型は$A$、抽象の型は$A\to A$である。

$K$でも本体$x$の型は$A$である。内側の抽象は$B\to A$、外側まで含めると$A\to(B\to A)$になる。

$$
K:A\to(B\to A),\qquad a:A,\qquad K\,a:B\to A
$$

矢印は右結合なので、$K$の型は$A\to B\to A$とも書ける。

---

<!-- header: "型付きλ計算編 第1回 › 1. 関数の型 › 1.3 高階関数の型" -->

# <span class="slide-kind">講義</span>関数を受け取る型

関数を受け取るか返す関数を**高階関数**と呼ぶ。
$\mathrm{twice}$は関数$f:A\to A$と値$x:A$を受け取り、$f$を$x$に二度適用する。

$$
\begin{aligned}
\mathrm{twice}&\mathrel{:=}\lambda f:(A\to A).\lambda x:A.\,f\,(f\,x)\\
\mathrm{twice}&:(A\to A)\to(A\to A)
                \equiv (A\to A)\to A\to A
\end{aligned}
$$

右側の括弧は、矢印の右結合により省略できる。左側の括弧は、第1引数の型が$A\to A$であることを示すために必要である。

---

# <span class="slide-kind exercise">演習 1.3</span>関数合成の型

先に$g$を適用し、その結果に$f$を適用する関数の型を求めよ。

$$
\lambda f:(B\to C).\lambda g:(A\to B).\lambda x:A.\,f\,(g\,x)
$$

$g\,x$と$f\,(g\,x)$の型を順に書け。次に、三つの抽象を内側から一つずつ戻し、全体の型を求めよ。

---

# <span class="slide-kind answer">解答 1.3</span>関数合成の型

$x:A$を$g:A\to B$に渡すので、$g\,x:B$になる。
その結果を$f:B\to C$に渡すので、$f\,(g\,x):C$になる。

$$
\begin{array}{ll}
x\text{を受け取る} & A\to C \\
g\text{も受け取る} & (A\to B)\to A\to C \\
f\text{も受け取る} & (B\to C)\to(A\to B)\to A\to C
\end{array}
$$

括弧のある二つの型は、引数として受け取る関数の型である。

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第2章</p>

# 自己適用と停止性

- 2.1 自己適用の型
- 2.2 強正規化性

---

<!-- header: "型付きλ計算編 第1回 › 2. 自己適用と停止性 › 2.1 自己適用の型" -->

# <span class="slide-kind exercise">演習 2.1</span>自己適用の型

無型編で扱った自己適用$\lambda x.\,x\,x$を考える。$x$に単純型$T$を付けると、二つの$x$はどちらも同じ型$T$になる。

$$
\lambda x:T.\,\underbrace{x}_{\text{関数側}}\,\underbrace{x}_{\text{引数側}}
$$

引数側が$T$型で、結果が$U$型であると仮定する。適用の規則から、関数側にはどの型が必要か。

---

# <span class="slide-kind answer">解答 2.1</span>自己適用の型

関数側には$T\to U$が必要である。同じ$x$の型を$T$としたので、次の条件を満たさなければならない。

$$
T=T\to U
$$

右辺は$T$を含み、矢印が一つ以上多い。有限の式として作る単純型では、この条件を満たせない。

<!--
進行:
矢印を数えると、右辺にはTとUの中の矢印に加え、両者を結ぶ矢印が一つあることを確認する。
-->

---

<!-- header: "型付きλ計算編 第1回 › 2. 自己適用と停止性 › 2.2 強正規化性" -->

# <span class="slide-kind">講義</span>強正規化性

変数・抽象・適用だけからなる単純型付きλ計算では、型が付いた項から無限のβ簡約列を作ることはできない。この性質を**強正規化性**と呼ぶ。

無型編の$\Omega$には、型を付けられない自己適用が含まれる。$\Omega$のように一手ごとに同じ項へ戻り続ける例は、この系では型が付かない。

<!--
補足:
「強」は、β簡約箇所をどの順に選んでも無限には続かないことを表す。「弱」は、正規形に到達する簡約列が少なくとも一つあることを表す。
無型編の(λ x. y) Ωは、外側を先に簡約すればyになる。引数のΩだけを選び続ければ無限に簡約できるので、弱正規化するが強正規化しない。
無型編のLean演習では、無型の項をLeanのデータとして表現し、そのデータを書き換えていた。

用語:
- 強正規化性 = strong normalization /strɔŋ ˌnɔrmələˈzeɪʃən/

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §§7.1–7.2（定理7.2）。https://arxiv.org/pdf/0804.3434#page=72
-->

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第3章</p>

# Leanでの確認

- 3.1 型の表示
- 3.2 同じ関数の2回適用
- 3.3 自己適用の確認

---

<!-- header: "型付きλ計算編 第1回 › 3. Leanでの確認 › 3.1 型の表示" -->

# <span class="slide-kind">Lean 導入</span>Leanでの型注釈

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Ftyped%2Flecture-01-simple-types.lean)。

Leanでは$\mathbb N$を`Nat`、真偽値の型を`Bool`と書く。講義の$\lambda x:\mathbb N.\,x$は、次の`fun`から始まる式に対応する。左の編集欄で、その行にカーソルを置く。

```lean
#check (fun (x : Nat) => x)
```

`#check`は式の型を右のInfoviewに表示する。この式の型は`Nat → Nat`である。

---

# <span class="slide-kind exercise">Lean 演習 3.1</span>部分適用の型

`first`は前の演習の$K$を、$A=\mathbb N$、$B$を真偽値の型として書いた関数である。

$$
\mathrm{first}:\mathbb N\to\mathrm{Bool}\to\mathbb N
$$

次の二つの式の型を予想してから、Leanの結果欄で確かめよ。

```lean
#check (first 3)
#check (first 3 true)
```

---

# <span class="slide-kind answer">Lean 解答 3.1</span>部分適用の型

- `first 3`は`Bool → Nat`。真偽値を一つ受け取る関数が残る。
- `first 3 true`は`Nat`。真偽値を渡し終えた結果である。

```lean
#eval first 3 true
```

簡約した結果は`3`である。

---

<!-- header: "型付きλ計算編 第1回 › 3. Leanでの確認 › 3.2 同じ関数の2回適用" -->

# <span class="slide-kind exercise">Lean 演習 3.2</span>同じ関数の2回適用

無型編のチャーチ数2と同じ形の項に型を付ける。

$$
\mathrm{twice}\mathrel{:=}\lambda f:(\mathbb N\to\mathbb N).\,
\lambda x:\mathbb N.\,f\,(f\,x)
$$

`addOne`は自然数に1を足す関数である。`twice addOne`の型と、`twice addOne 3`を簡約した結果を予想せよ。次にLeanで確かめよ。

---

# <span class="slide-kind answer">Lean 解答 3.2</span>同じ関数の2回適用

`twice addOne`は`Nat → Nat`である。自然数`3`を渡すと、1を足す操作を二度適用して`5`になる。

```lean
#check (twice addOne)
#eval twice addOne 3
```

`addOne`を`identity`に変えたときも、まず型と値を予想してから確かめよ。

---

<!-- header: "型付きλ計算編 第1回 › 3. Leanでの確認 › 3.3 自己適用の確認" -->

# <span class="slide-kind">Lean 補足</span>自己適用の型検査

演習用コードの末尾にある次の行で、行頭の`--`を外してからカーソルを置け。

```lean
#check (fun x => x x)
```

Leanは、関数側の`x`で関数を期待したと報告する。どの単純型を選んでも自己適用に型が付かない理由は、演習2.1の等式$T=T\to U$で確かめた。

確認後は、行頭に`--`を戻せ。

<!--
補足:
Lean 4.36では「Function expected at x」と、xの型を表す未決定の記号が表示される。無型の項を手計算した例と対応させ、Leanの診断文はその式を受理できなかった箇所として読む。
-->

---

<!-- header: "型付きλ計算編 第1回 › まとめ" -->

# 第1回のまとめ

1. **関数の型**　変数・抽象・適用の規則で、恒等関数・$K$・関数合成の型を求めた。
2. **自己適用と停止性**　自己適用に単純型が付かない理由を確認した。
3. **Leanでの確認**　手計算で予想した型と値をLeanで確かめた。

割り算の入力を$\mathbb N$とする型では、割る数に$0$も含まれる。次回は、使える値の範囲を型でどう扱うかを考える。

<!--
補足:
カリー・ハワード対応では、命題を型として読み、その型を持つ項を証明として読む。たとえば恒等関数は、Aを仮定してAを得るという含意の証明に対応する。
無型編第1回のLeanソースでは、チャーチ数の操作に使う型αも引数になっていた。System Fでは、その多相性に対応する型を∀α. (α → α) → α → αと書く。

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §6.5（カリー・ハワード対応）。https://arxiv.org/pdf/0804.3434#page=60
- Peter Selinger, Lecture Notes on the Lambda Calculus, §8.3.2（System Fのチャーチ数）。https://arxiv.org/pdf/0804.3434#page=76
-->
