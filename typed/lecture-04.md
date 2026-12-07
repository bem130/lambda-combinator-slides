---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 型付きλ計算編 第4回　依存型と証明
description: 値に依存する型で、組と関数の仕様を表す。
url: https://bem130.github.io/lambda-combinator-slides/typed/lecture-04.html
image: https://bem130.github.io/lambda-combinator-slides/typed/lecture-04-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 型とは何か

型付きλ計算編　第4回　依存型と証明

値に依存する型で、組と関数の仕様を表す。

<!--
進行:
長さ3の列と長さ2の列を板書する。要素の型が同じでも長さを条件として区別できるかを問う。
-->

---

# 第3回の復習

第3回のLean演習では、非零整数を**値と証明の組**として表した。

$$
\mathrm{NonZero}\mathrel{:=}\{x:\mathbb Z\mid x\ne0\}
$$

証明する命題は、第1成分の値$x$によって決まる。今回は、組に入れるデータの型や、関数が返す結果の型にも値を使う。

---

# 第4回の見通し

<div class="split">
<div>

## 今回理解したい点

- 値によって変わる型を読み取る
- 依存ペアと依存関数の型を手で求める
- 長さと添字の仕様や、等式の証明をLeanで確かめる

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 値で添字付けした型
2. 依存関数と命題
3. Leanでの確認

</aside>
</div>

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第1章</p>

# 値で添字付けした型

- 1.1 長さ付きベクトル
- 1.2 依存ペア

---

<!-- header: "型付きλ計算編 第4回 › 1. 値で添字付けした型 › 1.1 長さ付きベクトル" -->

# <span class="slide-kind">講義</span>長さ付きベクトル

$n$個の$A$型の要素を順に並べた列の型を$\mathrm{Vec}\,A\,n$と書く。

$$
[7,7,7]:\mathrm{Vec}\,\mathbb N\,3
\qquad
[7,7]:\mathrm{Vec}\,\mathbb N\,2
$$

要素の型は同じでも、長さが異なれば型が異なる。型を選ぶために使う値$n$を、この型族の**添字**と呼ぶ。

<!--
補足:
無型編第3回では、リストを畳み込みの仕方を受け取る関数で表した。ここでは要素の型と長さを型の情報に含める。スライドのVecはLeanのVectorに対応する。

用語:
- 依存型 = dependent type /dɪˈpɛndənt taɪp/
- 型族 = type family /taɪp ˈfæməli/
- 添字 = index /ˈɪndɛks/
-->

---

# <span class="slide-kind exercise">演習 1.1</span>長さによる型の判定

次の列の型を$\mathrm{Vec}\,\mathbb N\,n$の形で書け。

1. $[4,1]$
2. $[4,1,0]$
3. 空列$[\,]$（要素型は$\mathbb N$とする）

第1問の列を$\mathrm{Vec}\,\mathbb N\,3$を要求する関数に渡せるか。

---

# <span class="slide-kind answer">解答 1.1</span>長さによる型の判定

1. 要素が2個なので$\mathrm{Vec}\,\mathbb N\,2$。
2. 要素が3個なので$\mathrm{Vec}\,\mathbb N\,3$。
3. 要素が0個なので$\mathrm{Vec}\,\mathbb N\,0$。

第1問の列の長さは2である。長さ3の列を要求する箇所には、そのまま渡せない。

---

<!-- header: "型付きλ計算編 第4回 › 1. 値で添字付けした型 › 1.2 依存ペア" -->

# <span class="slide-kind">講義</span>依存ペアの型

第2成分の型が第1成分の値で決まる組を**依存ペア**と呼ぶ。

$$
\begin{aligned}
&\sum_{n:\mathbb N}\mathrm{Vec}\,\mathbb N\,n\\\\
&(2,[4,1]),\quad (3,[4,1,0])
\end{aligned}
$$

上段は「長さ$n$と、長さ$n$の列の組」の型である。下段の二つはどちらもこの型に属する。

<!--
補足:
Σはここでは数の和を取る記号ではない。全てのnについて、第1成分にn、第2成分にそのnに対応する型の値を入れられる組を表す。LeanのSigmaでは第2成分もデータである。Subtypeも依存する組として読めるが、第2成分が命題の証明である。

用語:
- 依存ペア = dependent pair /dɪˈpɛndənt pɛr/
- 依存和型 = dependent sum type /dɪˈpɛndənt sʌm taɪp/

参考:
- The Lean Language Reference, Tuples. https://lean-lang.org/doc/reference/latest/Basic-Types/Tuples/
-->

---

# <span class="slide-kind exercise">演習 1.2</span>依存ペアの成分

型$\sum_{n:\mathbb N}\mathrm{Vec}\,\mathbb N\,n$の組として、次の二つを調べよ。

1. $(3,[4,1])$
2. $(0,[\,])$

第1成分をもとに、第2成分に必要な型を書き、各組がこの型に属するか判定せよ。

---

# <span class="slide-kind answer">解答 1.2</span>依存ペアの成分

1. 第1成分は3なので、第2成分に$\mathrm{Vec}\,\mathbb N\,3$が必要である。列の長さは2なので、この組は属さない。
2. 第1成分は0なので、第2成分に$\mathrm{Vec}\,\mathbb N\,0$が必要である。空列の長さは0なので、この組は属する。

第3回の非零整数でも、第1成分が$3$なら第2成分は$3\ne0$の証明になる。

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第2章</p>

# 依存関数と命題

- 2.1 依存関数の適用
- 2.2 長さと添字の仕様
- 2.3 命題と証明

---

<!-- header: "型付きλ計算編 第4回 › 2. 依存関数と命題 › 2.1 依存関数の適用" -->

# <span class="slide-kind">講義</span>依存関数の型

引数$x$の値によって、結果の型$B(x)$が変わる関数を**依存関数**と呼ぶ。

$$
f:(x:A)\to B(x),\qquad a:A
\quad\Longrightarrow\quad f\,a:B(a)
$$

適用では、結果の型にも実際の引数$a$を代入する。$B$が$x$に依存しないときは、第1回の$A\to B$と同じである。

<!--
補足:
この型はΠ型とも呼ばれ、Π x:A. B(x)と書くことがある。Leanでは(n : Nat) → ...のように書く。型を引数にする多相関数にも同じ束縛の記法が使われる。

用語:
- 依存関数型 = dependent function type /dɪˈpɛndənt ˈfʌŋkʃən taɪp/

参考:
- Theorem Proving in Lean 4, Dependent Type Theory. https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/
-->

---

# <span class="slide-kind exercise">演習 2.1</span>部分適用後の結果型

$\mathrm{copies}$は、長さ$n$と値$x$を順に受け取り、$x$を$n$個並べる。

$$
\mathrm{copies}:(n:\mathbb N)\to\mathbb N\to\mathrm{Vec}\,\mathbb N\,n
$$

1. $\mathrm{copies}\,3$の型を求めよ。
2. $\mathrm{copies}\,3\,7$の型と値を求めよ。

---

# <span class="slide-kind answer">解答 2.1</span>部分適用後の結果型

1. $n$に$3$を代入する。値を受け取る矢印が残る。

$$\mathrm{copies}\,3:\mathbb N\to\mathrm{Vec}\,\mathbb N\,3$$

2. $7$を渡すと、その値を3個並べた列になる。

$$\mathrm{copies}\,3\,7=[7,7,7]:\mathrm{Vec}\,\mathbb N\,3$$

---

<!-- header: "型付きλ計算編 第4回 › 2. 依存関数と命題 › 2.2 長さと添字の仕様" -->

# <span class="slide-kind">講義</span>連結後の長さと添字

長さ$n$の列と長さ$m$の列を連結すると、長さは$n+m$になる。この結果を$\mathrm{Vec}\,A\,(n+m)$と書ける。

長さ$n$の列の添字を$0$から数えると、使える添字は$0\le i<n$である。Leanではこの範囲の自然数の型を`Fin n`と書く。

たとえば長さ3の列に使える添字は$0,1,2$である。

---

# <span class="slide-kind exercise">演習 2.2</span>連結結果と添字

$[7,7]$と$[9,9,9]$をこの順で連結する。

1. 結果の型と値を求めよ。
2. 添字$2$にある値を求めよ。
3. 添字$5$を使えるか。長さと比較して理由を述べよ。

---

# <span class="slide-kind answer">解答 2.2</span>連結結果と添字

1. 長さは$2+3=5$である。結果は$[7,7,9,9,9]:\mathrm{Vec}\,\mathbb N\,5$。
2. $0$から数えるので、添字$2$の値は$9$である。
3. 添字$5$は使えない。$5<5$が成り立たず、使える最後の添字は$4$である。

---

<!-- header: "型付きλ計算編 第4回 › 2. 依存関数と命題 › 2.3 命題と証明" -->

# <span class="slide-kind">講義</span>命題を型として扱う関数

**カリー・ハワード対応**では、命題を型として表し、その型を持つ項を命題の証明として読む。

$$
\mathrm{copiesLength}:
(n:\mathbb N)\to(x:\mathbb N)\to
\bigl(\mathrm{length}(\mathrm{copies}\,n\,x)=n\bigr)
$$

$n$と$x$を渡すと、その値に対応した等式の証明が返る。たとえば$n=3$、$x=7$なら、$[7,7,7]$の長さが$3$であることの証明になる。

<!--
補足:
含意P ⇒ Qに対応する型はP → Qである。Pの証明を受け取ってQの証明を返す。全称命題は、値を受け取って各値についての証明を返す依存関数として表せる。

用語:
- カリー・ハワード対応 = Curry–Howard correspondence /ˈkɝi ˈhaʊərd ˌkɔrəˈspɑndəns/

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §6.5. https://arxiv.org/pdf/0804.3434#page=60
-->

---

<!-- _class: section -->
<!-- _header: "" -->

<p class="section-num">第3章</p>

# Leanでの確認

- 3.1 長さの型と依存ペア
- 3.2 連結と添字の検査
- 3.3 等式の証明

---

<!-- header: "型付きλ計算編 第4回 › 3. Leanでの確認 › 3.1 長さの型と依存ペア" -->

# <span class="slide-kind">Lean 導入</span>長さを型に持つベクトル

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Ftyped%2Flecture-04-dependent-types.lean)。

```lean
def copies : (n : Nat) → Nat → Vector Nat n :=
  fun n x => Vector.replicate n x
```

`Vector Nat n`の`n`は長さである。`#check`で長さを含む型を、`#eval`で列の要素を確かめる。`.toArray`は列の要素を配列として表示するために使う。

---

# <span class="slide-kind exercise">Lean 演習 3.1</span>長さの型と依存ペア

演習2.1の型と値を、次の行で確かめよ。

```lean
#check (copies 3 : Nat → Vector Nat 3)
#eval (copies 3 7).toArray
```

`packCopies`は長さとベクトルを組にする。`packCopies 2 4`の二つの成分を予想し、`.1`と`.2.toArray`を使って確かめよ。

---

# <span class="slide-kind answer">Lean 解答 3.1</span>長さの型と依存ペア

`copies 3`の型は`Nat → Vector Nat 3`であり、`copies 3 7`の要素は`#[7, 7, 7]`である。

```lean
#eval (packCopies 2 4).1
#eval (packCopies 2 4).2.toArray
```

第1成分は`2`、第2成分の型は`Vector Nat 2`である。第2成分の要素は`#[4, 4]`になる。

---

<!-- header: "型付きλ計算編 第4回 › 3. Leanでの確認 › 3.2 連結と添字の検査" -->

# <span class="slide-kind exercise">Lean 演習 3.2</span>連結と添字の検査

`both`は`appendCopies 2 3 7 9`である。演習2.2の結果をLeanで確かめよ。

```lean
#check (both : Vector Nat 5)
#eval both.get ⟨2, by decide⟩
```

添字を`4`に変えると何を得るか予想せよ。次に`5`に変えたとき、Leanが求める条件を確認せよ。

---

# <span class="slide-kind answer">Lean 解答 3.2</span>連結と添字の検査

長さは`2 + 3`であり、型注釈の`5`と計算で一致する。

- 添字`2`は`9`を指す。添字`4`も`9`を指す。
- 添字`5`には`5 < 5`の証明が必要になる。これは偽なので受理されない。

末尾の型注釈`Vector Nat 2`を試すと、長さ3の列を長さ2としては渡せないことも確認できる。試した行はコメントに戻せ。

---

<!-- header: "型付きλ計算編 第4回 › 3. Leanでの確認 › 3.3 等式の証明" -->

# <span class="slide-kind exercise">Lean 演習 3.3</span>等式の証明の型

`copiesLength`に`3`と`7`を渡すと、何を述べる等式の証明になるか。次にその型をLeanで確かめよ。

```lean
#check (copiesLength 3 7 : (copies 3 7).toArray.size = 3)
```

`0`と`7`を渡した場合の等式を予想し、同じように型注釈を書け。

---

# <span class="slide-kind answer">Lean 解答 3.3</span>等式の証明の型

`copiesLength 3 7`は、`7`を3個並べた列の長さが`3`だという証明である。長さ`0`の場合も同じ定理を使える。

```lean
#check (copiesLength 0 7 : (copies 0 7).toArray.size = 0)
```

Leanの型検査は、渡した証明の型が、ここで主張した等式と合うかを確かめる。

---

# <span class="slide-kind">Lean 補足</span>計算で確かめる等式

```lean
example : (copies 3 7).toArray.size = 3 := rfl
```

`rfl`は、等式の両辺が計算によって同じになるとき、その等式の証明に使える。この例では左辺も`3`に簡約される。

`copies 3 7`を`copies 0 7`に変え、成り立つ等式を`rfl`で示せ。

<!--
補足:
この例では長さが具体的なので計算で一致する。一般のnに対するcopiesLengthの証明では、Vectorの配列の長さを与える補題size_toArrayを使っている。
-->

---

<!-- header: "型付きλ計算編 第4回 › まとめ" -->

# 第4回のまとめ

1. **値で添字付けした型**　長さ付きベクトルと依存ペアの型を読んだ。
2. **依存関数と命題**　実際の引数を結果の型に代入し、命題も結果の型に書けることを確認した。
3. **Leanでの確認**　連結後の長さ、添字の範囲、等式の証明を型検査で確かめた。

---

<!-- _header: "" -->

<!-- _class: section -->

# 型とは何か

**型は、値や関数が満たす条件を、検査できる形で表す。**

引数と結果の型から始め、非零の条件、列の長さ、等式の証明まで型で表した。

<!--
進行:
無型編の問い「計算とは何か」を振り返る。式の書き換えが計算を記述し、型の規則がその式をどの条件で使えるかを記述する。長さ付きベクトルの例で、計算した結果の長さと、それを利用する側が要求する長さの両方を回収する。
-->
