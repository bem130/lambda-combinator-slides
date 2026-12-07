---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 型付きλ計算編 第2回　部分型と変性
description: 型の異なる値や関数を、どの向きなら置き換えられるかを調べる。
url: https://bem130.github.io/lambda-combinator-slides/typed/lecture-02.html
image: https://bem130.github.io/lambda-combinator-slides/typed/lecture-02-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 型とは何か

型付きλ計算編　第2回　部分型と変性

型の異なる値や関数を、どの向きなら置き換えられるかを調べる。

<!--
進行:
正負を含む整数を使う。非零整数を受け取る場所に0を渡せるか、逆向きならどうなるかを考えさせる。
-->

---

# 第1回の復習

第1回では、$f:A\to B$に$a:A$を渡すと、$f\,a:B$になると学んだ。

今回は、引数が$A$より条件の厳しい型を持つ場合を考える。

$$
f:\mathbb Z\to\mathbb Z,\qquad x:\text{非零整数}
$$

$f$に$x$を渡せるだろうか。

---

# 第2回の見通し

<div class="split">
<div>

## 今回理解したい点

- 部分型の向きを、値を置く場所から判断する
- 関数型の引数が反変、結果が共変である理由を説明する
- Leanで型を合わせる処理を確認する

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 部分型と置換
2. 関数型の部分型
3. Leanでの確認

</aside>
</div>

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第1章</p>

# 部分型と置換

- 1.1 整数と非零整数
- 1.2 部分型の導出

---

<!-- header: "型付きλ計算編 第2回 › 1. 部分型と置換 › 1.1 整数と非零整数" -->

# <span class="slide-kind">講義</span>置換できる向き

$S$型の値を、$T$型を要求する場所で使えるとき、$S$は$T$の**部分型**であるといい、$S<:T$と書く。

$\mathrm{NonZero}$を非零整数の型、$\mathbb Z$を整数の型とする。

$$
\mathrm{NonZero}<:\mathbb Z
$$

非零整数はどれも整数である。整数には$0$もあるので、逆向きの置換は成り立たない。

<!--
補足:
整数の例では集合の包含で考えられる。関数型の部分型は、呼び出し側が期待する入力と出力を満たすかで調べる。

用語:
- 部分型 = subtype /ˈsʌbtaɪp/
- 部分型関係 = subtyping /ˈsʌbˌtaɪpɪŋ/
- 上位型 = supertype /ˈsuːpərtaɪp/
-->

---

# <span class="slide-kind">講義</span>部分型の使用規則

項$e$が$S$型を持ち、$S<:T$なら、$e$を$T$型として使える。

$$
\frac{e:S\qquad S<:T}{e:T}
$$

$f:\mathbb Z\to\mathbb Z$と$x:\mathrm{NonZero}$があれば、まず$x$を$\mathbb Z$型として扱い、それから適用の規則で$f\,x:\mathbb Z$を得る。

<!--
用語:
- 部分型を上位型として使う規則 = subsumption /səbˈsʌmpʃən/
-->

---

<!-- header: "型付きλ計算編 第2回 › 1. 部分型と置換 › 1.2 部分型の導出" -->

# <span class="slide-kind">講義</span>反射律と推移律

同じ型を要求する場所には、その型の値を置ける。これを**反射律**と呼ぶ。

$$S<:S$$

$S$の値を$T$として、$T$の値を$U$として使えるなら、$S$の値を$U$として使える。これを**推移律**と呼ぶ。

$$
\frac{S<:T\qquad T<:U}{S<:U}
$$

---

# <span class="slide-kind exercise">演習 1.2</span>部分型関係の導出

$\mathrm{EvenNonZero}$を$0$以外の偶数の型とする。次の関係を仮定する。

$$
\mathrm{EvenNonZero}<:\mathrm{NonZero},
\qquad
\mathrm{NonZero}<:\mathbb Z
$$

1. $\mathrm{EvenNonZero}<:\mathbb Z$を導け。
2. 逆向きの置換ができないことを、一つの整数で示せ。

---

# <span class="slide-kind answer">解答 1.2</span>部分型関係の導出

1. 二つの関係に推移律を適用する。

$$
\frac{\mathrm{EvenNonZero}<:\mathrm{NonZero}
      \qquad \mathrm{NonZero}<:\mathbb Z}
     {\mathrm{EvenNonZero}<:\mathbb Z}
$$

2. たとえば$0$は$\mathbb Z$に属するが、$\mathrm{EvenNonZero}$には属さない。

<!--
補足:
0は偶数である。排除される理由は「非零」の条件にある。1も別の反例になる。
-->

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第2章</p>

# 関数型の部分型

- 2.1 引数の反変性
- 2.2 結果の共変性
- 2.3 関数型の判定

---

<!-- header: "型付きλ計算編 第2回 › 2. 関数型の部分型 › 2.1 引数の反変性" -->

# <span class="slide-kind">講義</span>呼び出し側から見た引数

呼び出し側が$\mathrm{NonZero}\to\mathbb Z$を要求しているとする。渡される引数は必ず非零整数である。

すべての整数を受け取れる関数は、非零整数も受け取れる。したがって、次の向きの置換が成り立つ。

$$
(\mathbb Z\to\mathbb Z)<:(\mathrm{NonZero}\to\mathbb Z)
$$

入力に当たる型の関係は$\mathrm{NonZero}<:\mathbb Z$である。入力の型と関数全体で部分型の向きが逆になる性質を**反変性**と呼ぶ。

<!--
用語:
- 反変 = contravariant /ˌkɑntrəˈvɛriənt/
- 反変性 = contravariance /ˌkɑntrəˈvɛriəns/
-->

---

# <span class="slide-kind exercise">演習 2.1</span>引数を共変にした場合の反例

次の関数を$\mathbb Z\to\mathbb Z$として使えると仮定する。

$$
f:\mathrm{NonZero}\to\mathbb Z,\qquad f\,d=6/d
$$

呼び出し側が渡せる整数のうち、元の$f$が受け取れない値を一つ挙げ、その理由を述べよ。

<!--
補足:
整数の商の仕様はここで問わない。問題は、非零の引数を要求する場所に条件を満たさない値が渡ることである。
-->

---

# <span class="slide-kind answer">解答 2.1</span>引数を共変にした場合の反例

$\mathbb Z\to\mathbb Z$を受け取った呼び出し側には、$0:\mathbb Z$を渡す権利がある。

$$
\underbrace{f}_{\mathrm{NonZero}\to\mathbb Z}\;
\underbrace{0}_{\mathbb Z}
$$

元の$f$が要求する引数は$\mathrm{NonZero}$なので、この適用は許されない。引数の型を広げた関数として$f$を扱うと、呼び出し側の仮定が崩れる。

---

<!-- header: "型付きλ計算編 第2回 › 2. 関数型の部分型 › 2.2 結果の共変性" -->

# <span class="slide-kind">講義</span>結果の共変性

結果として整数が必要な場所には、非零整数を返す関数を置ける。結果はいつでも整数として使える。

$$
(\mathbb Z\to\mathrm{NonZero})<:(\mathbb Z\to\mathbb Z)
$$

結果に当たる型の関係は$\mathrm{NonZero}<:\mathbb Z$である。結果の型と関数全体で部分型の向きが同じになる性質を**共変性**と呼ぶ。

<!--
用語:
- 共変 = covariant /koʊˈvɛriənt/
- 共変性 = covariance /koʊˈvɛriəns/
-->

---

<!-- header: "型付きλ計算編 第2回 › 2. 関数型の部分型 › 2.3 関数型の判定" -->

# <span class="slide-kind">講義</span>関数型の部分型規則

左側の関数を、右側の関数が必要な場所で使う。

$$
\frac{A_2<:A_1\qquad B_1<:B_2}
     {(A_1\to B_1)<:(A_2\to B_2)}
$$

- 呼び出し側が渡す$A_2$型の値を、左側の関数が受け取れる。
- 左側の関数が返す$B_1$型の値を、呼び出し側が$B_2$型として使える。

<!--
参考:
- Cornell University, CS 4120, Subtyping. https://www.cs.cornell.edu/courses/cs4120/2022sp/notes/subtyping/

補足:
発展例として、名前欄と年齢欄を持つ読み取り専用レコードは、名前欄だけを読む処理に渡せる。これはレコードの幅部分型の例である。
-->

---

# <span class="slide-kind exercise">演習 2.3</span>入力と出力の部分型判定

$N=\mathrm{NonZero}$、$Z=\mathbb Z$とする。

1. $(Z\to N)<:(N\to Z)$を導け。
2. $(N\to Z)<:(Z\to N)$の判定では、入力と出力にそれぞれどの条件が必要か。

---

# <span class="slide-kind answer">解答 2.3</span>入力と出力の部分型判定

1. 元の関数が$Z$を受け取り、呼び出し側が渡す$N$を受け取れる。返す$N$も、呼び出し側が期待する$Z$として使える。

$$
\frac{N<:Z\qquad N<:Z}{(Z\to N)<:(N\to Z)}
$$

2. 逆向きには、入力にも出力にも$Z<:N$が必要である。$0$が反例なので、どちらの条件も満たさない。

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第3章</p>

# Leanでの確認

- 3.1 引数の制限
- 3.2 引数と結果の変換

---

<!-- header: "型付きλ計算編 第2回 › 3. Leanでの確認 › 3.1 引数の制限" -->

# <span class="slide-kind">Lean 導入</span>型強制と値の取り出し

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Ftyped%2Flecture-02-subtyping.lean)。

Leanの`NonZero`は非零整数の値と、非零であることの証明を持つ。値は`x.val`で取り出せる。

`addOne x`のように整数が必要な場所では、Leanがこの変換を補える。この仕組みを**型強制**と呼ぶ。

今回の関数型の置換は、引数と結果を変換する関数として書く。

<!--
用語:
- 型強制 = coercion /koʊˈɝʃən/

参考:
- The Lean Language Reference, Coercing Between Types. https://lean-lang.org/doc/reference/latest/Coercions/Coercing-Between-Types/
-->

---

# <span class="slide-kind exercise">Lean 演習 3.1</span>引数の制限

`restrictInput`は、整数を受け取る関数を、非零整数の範囲で使うための関数である。

```lean
def restrictInput : (Int → Int) → NonZero → Int :=
  fun f x => f x.val
```

`restrictInput addOne`の型と、これを非零整数`two`に適用した結果を予想せよ。`#check`と`#eval`で確かめよ。

---

# <span class="slide-kind answer">Lean 解答 3.1</span>引数の制限

`restrictInput addOne`の型は`NonZero → Int`である。`two`の値は`2`なので、結果は`3`になる。

```lean
#check (restrictInput addOne : NonZero → Int)
#eval restrictInput addOne two
```

`addOneOnNonZero two`でも同じ値を得る。定義を読み、`x.val`をどこでLeanが補うか確かめよ。

---

<!-- header: "型付きλ計算編 第2回 › 3. Leanでの確認 › 3.2 引数と結果の変換" -->

# <span class="slide-kind exercise">Lean 演習 3.2</span>引数と結果の変換

`alwaysTwo`は入力によらず非零整数`two`を返す。演習2.3で導いた向きの置換を次の関数で確かめる。

```lean
def adapt : (Int → NonZero) → NonZero → Int :=
  fun f x => (f x.val).val
```

二つの`.val`の役割を説明せよ。`adapt alwaysTwo negativeTwo`の型と値を予想し、Leanで確かめよ。

---

# <span class="slide-kind answer">Lean 解答 3.2</span>引数と結果の変換

入力の`.val`は非零整数`-2`を整数として渡す。結果の`.val`は`alwaysTwo`が返す非零整数を整数として取り出す。

```lean
#check (adapt alwaysTwo : NonZero → Int)
#eval adapt alwaysTwo negativeTwo
```

結果は整数`2`である。末尾の二つのコメント行を一行ずつ有効にし、Leanが拒む箇所を確かめよ。確認後は行頭の`--`を戻せ。

---

<!-- header: "型付きλ計算編 第2回 › まとめ" -->

# 第2回のまとめ

1. **部分型と置換**　使える向きを調べ、推移律で関係を導いた。
2. **関数型の部分型**　引数は反変、結果は共変になる理由を、呼び出し側から説明した。
3. **Leanでの確認**　型を合わせる変換を書き、関数を適用した結果を確かめた。

次回は、非零という条件そのものを型に書く。
