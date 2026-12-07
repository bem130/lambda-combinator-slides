---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 第2回　SKIとイオタ
description: 第1回のλ項を、定数記号の適用と書き換えで表す。
url: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-02.html
image: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-02-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 変数なしで計算する

第2回　SKIとイオタ

第1回のλ項を、定数記号の適用と書き換えで表す。

<!--
進行:
第1回で代入前に束縛変数名を変更した例を振り返る。各コンビネータの簡約規則と必要な引数の個数を示し、束縛変数名の管理を省けることにつなげる。
-->

---

# <span class="slide-kind">講義</span>第1回の復習　λ項の簡約

- **β簡約**では、抽象の本体に引数を代入して一手進める。
- **α変換**では、自由変数の捕獲を避けるため、束縛変数名を付け替える。
- **チャーチ数**は関数の適用回数を表す。適用を組み合わせて加算と乗算を作った。

$$
(\lambda x.\lambda y.\,x)\,a\,b
\xrightarrow{\beta}(\lambda y.\,a)\,b
\xrightarrow{\beta}a
$$

<!--
進行:
例の最初のβ簡約を示す。次のβ簡約で第2引数が消える理由を聞く。先頭の抽象`λ x. λ y. x`は後でKとして使う。
-->

---

<!-- _header: "" -->

# 第2回の見通し

<div class="split">
<div>

## 今回理解したい点

- S・K・Iの簡約規則で、変数を含まない式を計算する
- ブラケット抽象と定義の展開で、閉じたλ項とSKI式を相互に変換する
- イオタの適用だけでKとSを組み立てる

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. コンビネータとSKI
2. λ項とSKI式の変換
3. イオタコンビネータ
4. Leanでの検算

</aside>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第1章</p>

# コンビネータとSKI

- 1.1 閉じた項
- 1.2 SKIの規則と簡約

---

<!-- header: "第2回 › 1. コンビネータとSKI › 1.1 閉じた項" -->


# <span class="slide-kind">講義</span>閉じたλ項

自由変数が一つもないλ項を**閉じた項**、またはこの講義では**コンビネータ**と呼ぶ。
$$
\lambda x.\,x \qquad \lambda x.\lambda y.\,x
$$
左右とも、各変数は項の内側にあるλに束縛されている。

<!--
用語:
- 閉じた項 = closed term /kloʊzd tɝm/
- コンビネータ = combinator /ˈkɑmbɪˌneɪtɚ/
-->

---

# <span class="slide-kind exercise">演習 1.1</span>自由変数の判定

<div class="split">
<div>
<div class="target-expr">

$\lambda x.\,x\,y$  
$\lambda x.\lambda y.\,x\,y$

</div>

それぞれ自由な変数を挙げ、閉じた項を選べ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

ある変数の出現を束縛する同名のλが外側になければ、その出現は自由である。

</aside>
</div>

<!--
進行:
式の左から順にλを探し、各変数の出現を対応する束縛に結び付けてもらう。第1問のyを自由変数と答えた受講者には、第2問でどの抽象が追加されたかを尋ねる。
-->

---

# <span class="slide-kind answer">解答 1.1</span>自由変数の判定

$\lambda x.\,x\,y$では$y$が自由である。$x$は束縛されている。

$\lambda x.\lambda y.\,x\,y$では$x$と$y$の両方が束縛されている。こちらが閉じた項である。

---

<!-- header: "第2回 › 1. コンビネータとSKI › 1.2 SKIの規則と簡約" -->


# <span class="slide-kind">講義</span>λ項としての$I$と$K$


$$
I\mathrel{:=}\lambda x.\,x \qquad K\mathrel{:=}\lambda x.\lambda y.\,x
$$
$I$は入力を返す。$K$は引数を二つ受け取り、第1引数を返す。

どちらの動きも第1回のβ簡約で確かめた。

<!--
用語:
- 恒等コンビネータ = identity combinator /aɪˈdɛntəti ˈkɑmbɪˌneɪtɚ/ (I /aɪ/)
- 定数コンビネータ = constant combinator /ˈkɑnstənt ˈkɑmbɪˌneɪtɚ/ (K /keɪ/)
-->

---

# <span class="slide-kind">講義</span>引数の複製

第1回では、引数$x$を二か所に置く式$\lambda x.\,x\,x$が作れた。

$I$と$K$は引数を残すか捨てるだけである。最初に$a$が一度だけ現れる式をこの二つの規則で簡約しても、$a\,a$にはならない。

引数を二か所に渡す部品として$S$を導入する。

---

# <span class="slide-kind">講義</span>λ項としての$S$


$$
S\mathrel{:=}\lambda x.\lambda y.\lambda z.\,x\,z\,(y\,z)
$$
$S$は第3引数$z$を$x$と$y$の両方に渡し、結果$x\,z$を$y\,z$に適用する。

<!--
用語:
- Sコンビネータ = S combinator /ɛs ˈkɑmbɪˌneɪtɚ/
- 引数の複製 = argument duplication /ˈɑrɡjəmənt ˌdupləˈkeɪʃən/
-->

---

# <span class="slide-kind">講義</span>SKIの式と簡約規則

式は定数$S,K,I$と適用から作れる。適用は左結合とする。

$I\,x\to x$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

規則の$x,y,z$は任意の式を表す。演習の$a,b,f,g$は書き換え規則を持たない。引数がどこに残るかを追うために使う。

<!--
用語:
- SKIコンビネータ計算 = SKI combinator calculus /ˌɛs ˌkeɪ ˈaɪ ˈkɑmbɪˌneɪtɚ ˈkælkjələs/
- 簡約規則 = reduction rule /rɪˈdʌkʃən rul/ (rewrite rule /ˈriraɪt rul/)
-->

---

# <span class="slide-kind exercise">演習 1.2-1</span>簡約箇所の選択

<div class="split">
<div>
<div class="target-expr">

$K\,(I\,a)\,b$  
$S\,f\,g\,a$  
$K\,S\,I\,a\,b$

</div>

それぞれ簡約し、規則が使えなくなる式を書け。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$I\,x\to x$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

適用は左結合。

</aside>
</div>

<!--
進行:
第1問から順に扱い、まず選べる簡約箇所を挙げてもらう。第3問では、Sに簡約規則を適用できるか判断するために引数を数えてもらう。
-->

---

# <span class="slide-kind answer">解答 1.2-1</span>簡約箇所の選択（1）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$K\,(I\,a)\,b$

<span class="note">外側の$K$の引数は$I\,a$と$b$</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$I\,a$</mark>

<span class="note">第2引数$b$を捨てる</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$a$</mark>

<span class="note">残った$I\,a$に恒等の規則</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 1.2-1</span>簡約箇所の選択（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$S\,f\,g\,a$

<span class="note">第3引数は$a$</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$(f\,a)\,(g\,a)$</mark>

<span class="note">第3引数を$f$と$g$の両方に渡す</span>

</div>
</div>

先頭の$f$と右側の$g$に簡約規則はない。

---

# <span class="slide-kind answer">解答 1.2-1</span>簡約箇所の選択（3）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$((K\,S\,I)\,a)\,b$

<span class="note">左結合を括弧で明示</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$(S\,a)\,b$</mark>

<span class="note">先頭の$K\,S\,I$だけを$S$にする</span>

</div>
</div>

$S$の第3引数がないので、ここで止まる。

---

# <span class="slide-kind exercise">演習 1.2-2</span>複製と恒等

<div class="split">
<div>
<div class="target-expr">

$S\,I\,I\,a$  
$S\,K\,K\,a$

</div>

それぞれ一手ずつ簡約し、$a$をどう使うか説明せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$I\,x\to x$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

適用は左結合。

</aside>
</div>

<!--
進行:
初手のSだけ書かせ、aがどの二か所に現れるかを確認する。その後、IとKの違いで何が残るかを比べる。
-->

---

# <span class="slide-kind answer">解答 1.2-2</span>複製と恒等（1）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$S\,I\,I\,a$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$I\,a\,(I\,a)$

<span class="note">両方の$I$に渡す</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$a\,(I\,a)$

<span class="note">左の部分に$I$の規則を使う</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$a\,a$</mark>

<span class="note">右の部分にも使う</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 1.2-2</span>複製と恒等（2）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$S\,K\,K\,a$

<span class="note">元の式</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$K\,a\,(K\,a)$</mark>

<span class="note">次は外側の$K$に注目</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$a$</mark>

<span class="note">第2引数を捨てる</span>

</div>
</div>

$S\,K\,K$はどの引数もそのまま返す。$I$の働きを$S$と$K$だけで表せた。

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第2章</p>

# λ項とSKI式の変換

- 2.1 ブラケット抽象
- 2.2 SKへの変換
- 2.3 SKI式からλ項への変換

---

<!-- header: "第2回 › 2. λ項とSKI式の変換 › 2.1 ブラケット抽象" -->


# <span class="slide-kind">講義</span>ブラケット抽象によるλ除去

$[x]M$は$\lambda x.\,M$と同じ働きをする式を表す。$M$は変数、コンビネータ、適用からなる。上から順に当て嵌まる規則を使う。

$[x]x \mathrel{:=} I$　自身を返す。

$[x]M \mathrel{:=} K\,M$　$x$が$M$に自由に現れない場合。

$[x](M\,N) \mathrel{:=} S\,([x]M)\,([x]N)$　それ以外の適用。

たとえば$x$が$a$と異なるなら、$[x]a$は$K\,a$になる。どんな引数を渡しても$a$を返す。

<!--
用語:
- ブラケット抽象 = bracket abstraction /ˈbrækət æbˈstrækʃən/
- λの除去 = lambda elimination /ˈlæmdə ɪˌlɪməˈneɪʃən/

補足:
[x]Mに引数Nを渡すと、MのxをNで置き換えた式まで簡約できる。Mがx自身ならIの規則、xを含まないならKの規則を使う。適用ならSの規則で左右にNを渡し、それぞれで同じ処理を行う。
-->

---

# <span class="slide-kind exercise">演習 2.1</span>自己適用からのλ除去

<div class="split">
<div>
<div class="target-expr">

$[x](x\,x)$

</div>

ブラケット抽象の定義を適用し、$x$が消えるところまで進めよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$[x]x \mathrel{:=} I$  
$[x](M\,N) \mathrel{:=} S\,([x]M)\,([x]N)$

</aside>
</div>

<!--
進行:
簡約が進まなくなったら、括弧内の`x x`が適用であることを示す。Sの右側に残る二つの`[x]x`を一つずつ変換してもらう。
-->

---

# <span class="slide-kind answer">解答 2.1</span>自己適用からのλ除去

<div class="steps">
<div class="step">

<span class="arrow"></span>

$[x](x\,x)$

<span class="note">元の式</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="redex">$S\,([x]x)\,([x]x)$</mark>

<span class="note">適用に対する定義</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$S\,I\,([x]x)$

<span class="note">左側を展開</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="changed">$S\,I\,I$</mark>

<span class="note">右側を展開</span>

</div>
</div>

渡された式を2回使うことは、さきほどの簡約で確かめた。

---

<!-- header: "第2回 › 2. λ項とSKI式の変換 › 2.2 SKへの変換" -->


# <span class="slide-kind">講義</span>閉じたλ項のSKへの変換

内側のλから順にブラケット抽象を適用すると、束縛されていた変数が消える。閉じたλ項では最後に自由変数も残らない。

$I$の代わりに$S\,K\,K$を使えば、閉じたλ項の計算を$S$と$K$の適用で表せる。

<!--
補足:
変換は内側の抽象から進める。途中の項には自由変数が現れることがある。変換対象が閉じた項なら、変換後の項に自由変数は残らない。
-->

---

<!-- header: "第2回 › 2. λ項とSKI式の変換 › 2.3 SKI式からλ項への変換" -->

# <span class="slide-kind">講義</span>SKI式からλ項への変換

SKI式の$S$、$K$、$I$をそれぞれのλ項に置き換える。適用では関数側と引数側を変換し、括弧の組み方を保つ。

$$
\begin{aligned}
I&\mathrel{:=}\lambda x.\,x\\
K&\mathrel{:=}\lambda x.\lambda y.\,x\\
S&\mathrel{:=}\lambda f.\lambda g.\lambda x.\,f\,x\,(g\,x)
\end{aligned}
$$

たとえば$K\,I$は$(\lambda x.\lambda y.\,x)\,(\lambda u.\,u)$になる。変換後はβ簡約で計算できる。

<!--
補足:
展開したλ項の外側に引数を渡すと、Iの一手は1回、Kは2回、Sは3回のβ簡約で再現できる。たとえばKに二つの引数を順に代入すると、SKIの規則と同じく第1引数が残る。
ここでのSは、1.2の定義の束縛変数名x、y、zを、それぞれf、g、xにα変換した表記である。展開する定義はすべて閉じたλ項である。IをS K Kで表せるように、一つの働きを複数の式で表せる。
-->

---

# <span class="slide-kind exercise">演習 2.3</span>自己適用への往復変換

<div class="split">
<div>

演習2.1では、$\lambda x.\,x\,x$から$S\,I\,I$を得た。今度は$S\,I\,I$をλ項に戻せ。

1. $S$と二つの$I$をλ項で置き換えよ。
2. $S$に二つの引数を順に渡し、残ったλの本体もβ簡約せよ。結果を元の$\lambda x.\,x\,x$と比べよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$S\mathrel{:=}\lambda f.\lambda g.\lambda x.\,f\,x\,(g\,x)$

$I\mathrel{:=}\lambda u.\,u$

束縛変数名はα変換で替えられる。

</aside>
</div>

<!--
進行:
S I Iの適用は左結合なので、まずSが第1引数のIを受け取る。二つのIは異なる束縛変数名で書いてもよい。
-->

---

# <span class="slide-kind answer">解答 2.3</span>自己適用への往復変換（1）

$S\,I\,I$を展開し、$S$の最初の二つの仮引数に順に代入する。

<div class="steps compact wide">
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\lambda g.\lambda x.\,f\,x\,(g\,x))\,(\lambda u.\,u)\,(\lambda v.\,v)$

<span class="note">$S$と二つの$I$を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda g.\lambda x.\,(\lambda u.\,u)\,x\,(g\,x))\,(\lambda v.\,v)$

<span class="note">第1引数を$f$へ代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\lambda x.\,(\lambda u.\,u)\,x\,((\lambda v.\,v)\,x)$

<span class="note">第2引数を$g$へ代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 2.3</span>自己適用への往復変換（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\lambda x.\,(\lambda u.\,u)\,x\,((\lambda v.\,v)\,x)$

<span class="note">前のページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\lambda x.\,x\,((\lambda v.\,v)\,x)$

<span class="note">左の恒等関数を適用</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\lambda x.\,x\,x$

<span class="note">右の恒等関数を適用</span>

</div>
</div>

ブラケット抽象で得た$S\,I\,I$をλ項に展開して簡約すると、元の自己適用の項に戻る。

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第3章</p>

# イオタコンビネータ

- 3.1 自己適用
- 3.2 KとSの構成

---

<!-- header: "第2回 › 3. イオタコンビネータ › 3.1 自己適用" -->


# <span class="slide-kind">講義</span>イオタコンビネータ


$$
\iota \mathrel{:=} \lambda f.\,f\,S\,K
$$
ここからは$S,K,I$に加えて、次の書き換え規則を使う。
$$
\iota\,x\to x\,S\,K
$$

$\iota$をλ項だけで書くには、定義の右辺にある$S$と$K$もλ項に展開する。

<!--
用語:
- イオタコンビネータ = iota combinator /aɪˈoʊtə ˈkɑmbɪˌneɪtɚ/
- 自己適用 = self-application /sɛlf ˌæpləˈkeɪʃən/
-->


---

# <span class="slide-kind exercise">演習 3.1</span>イオタの自己適用

<div class="split">
<div>
<div class="target-expr">

$\iota\,\iota$

</div>

まずこの項を簡約せよ。次に任意の引数$a$を渡すとどうなるか。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$\iota\,x\to x\,S\,K$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

最後に$S$の引数がいくつあるか数える。

</aside>
</div>

<!--
進行:
解答を出す前に、どの規則を使い、先頭に何個の引数があるか尋ねる。引数なしで止まる形を答えた後、任意のaを渡す問いに進む。
-->

---

# <span class="slide-kind answer">解答 3.1</span>イオタの自己適用（1）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$\iota\,\iota$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$\iota\,S\,K$

<span class="note">外側のイオタの規則</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$S\,S\,K\,K$

<span class="note">先頭のイオタの規則</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$S\,K\,(K\,K)$</mark>

<span class="note">先頭の$S$の規則</span>

</div>
</div>

先頭の$S$には引数が二つある。ここで止まる。

---

# <span class="slide-kind answer">解答 3.1</span>イオタの自己適用（2）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$S\,K\,(K\,K)\,a$

<span class="note">前の結果に引数を渡す</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$K\,a\,((K\,K)\,a)$</mark>

<span class="note">先頭の$S$の規則</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$a$</mark>

<span class="note">外側の$K$の規則</span>

</div>
</div>

$\iota\,\iota$は、引数を一つ渡したときに$I$と同じ働きをする。

<!--
進行:
前のスライドの簡約結果とIを示し、同じ働きをどう確認したかを尋ねる。どちらも任意の引数aに適用するとaを返すことを確認する。
-->

---

<!-- header: "第2回 › 3. イオタコンビネータ › 3.2 KとSの構成" -->


# <span class="slide-kind">講義</span>イオタの反復適用の記法

前の演習の結果を$A$と呼び、イオタを一つずつ足す。
$$
A\mathrel{:=}\iota\,\iota,\quad B\mathrel{:=}\iota\,A,\quad C\mathrel{:=}\iota\,B,\quad D\mathrel{:=}\iota\,C
$$
$A\,a\xrightarrow{*}a$を任意の$a$について使える。$\xrightarrow{*}$は0手以上の簡約をまとめた矢印である。

---

# <span class="slide-kind exercise">演習 3.2-1</span>イオタの多重適用

<div class="split">
<div>
<div class="target-expr">

$B\equiv_{\mathrm{def}}\iota\,(\iota\,\iota)$

</div>

先ほどの$A$の働きを使って簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$\iota\,x\to x\,S\,K$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

$B\mathrel{:=}\iota\,A,\quad A\,a\xrightarrow{*}a$

</aside>
</div>

<!--
進行:
最初に外側のイオタを適用し、Aに何が渡るかを書かせる。途中の行を全部書ける受講者と、既知のAの働きを使う受講者の両方の答えを受け付ける。
-->

---

# <span class="slide-kind answer">解答 3.2-1</span>イオタの多重適用（1）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\iota\,A$

<span class="note">元の式</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$A\,S\,K$</mark>

<span class="note">外側のイオタの規則</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\iota\,\iota\,S\,K$

<span class="note">略記$A$を展開</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$\iota\,S\,K\,S\,K$

<span class="note">先頭の$\iota\,\iota$を簡約</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.2-1</span>イオタの多重適用（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\iota\,S\,K\,S\,K$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$S\,S\,K\,K\,S\,K$

<span class="note">先頭の$\iota\,S$を$S\,S\,K$にする</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$S\,K\,(K\,K)\,S\,K$

<span class="note">先頭の$S\,S\,K\,K$に$S$の規則</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$K\,S\,((K\,K)\,S)\,K$</mark>

<span class="note">次の$S$にも引数が三つある</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$S\,K$</mark>

<span class="note">先頭の$K$が第2引数を捨てる</span>

</div>
</div>

この簡約列は、$A\,S$が$S$を返し、最後の$K$が残ることを示す。

---

# <span class="slide-kind exercise">演習 3.2-2</span>イオタによる$K$の構成

<div class="split">
<div>
<div class="target-expr">

$C\equiv_{\mathrm{def}}\iota\,(\iota\,(\iota\,\iota))$

</div>

前の結果を使って簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$\iota\,x\to x\,S\,K$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

$C\mathrel{:=}\iota\,B,\quad B\xrightarrow{*}S\,K$

</aside>
</div>

<!--
進行:
前問で得たBの形を右欄で確認する。Bを展開した後も末尾のSとKを残し、先頭のSの三つの引数を順に読み上げる。
-->

---

# <span class="slide-kind answer">解答 3.2-2</span>イオタによる$K$の構成

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\iota\,B$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$B\,S\,K$

<span class="note">イオタの規則</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{*}$</span>

$S\,K\,S\,K$

<span class="note">$B$の簡約（前問）</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$K\,K\,(S\,K)$</mark>

<span class="note">先頭の$S$の規則</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$K$</mark>

<span class="note">第2引数を捨てる</span>

</div>
</div>

---

# <span class="slide-kind exercise">演習 3.2-3</span>イオタによる$S$の構成

<div class="split wide-target">
<div>
<div class="target-expr">

$D\equiv_{\mathrm{def}}\iota\,(\iota\,(\iota\,(\iota\,\iota)))$

</div>

前の結果を使って簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$\iota\,x\to x\,S\,K$  
$K\,x\,y\to x$  
$S\,x\,y\,z\to x\,z\,(y\,z)$

$D\mathrel{:=}\iota\,C,\quad C\xrightarrow{*}K$

</aside>
</div>

<!--
進行:
まず前問のCの結果を使わせる。最後のKに二つの引数が揃ったら、どちらを残すのかを答えてもらい、SとKが両方得られたことを確認する。
-->

---

# <span class="slide-kind answer">解答 3.2-3</span>イオタによる$S$の構成

<div class="steps">
<div class="step">

<span class="arrow"></span>

$\iota\,C$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$C\,S\,K$

<span class="note">イオタの規則</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{*}$</span>

<mark class="redex">$K\,S\,K$</mark>

<span class="note">$C$の簡約（前問）</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

<mark class="changed">$S$</mark>

<span class="note">第2引数を捨てる</span>

</div>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第4章</p>

# Leanでの検算

- 4.1 SKI項の入力と簡約
- 4.2 一手の簡約候補
- 4.3 イオタによる恒等関数

---

<!-- header: "第2回 › 4. Leanでの検算 › 4.1 SKI項の入力と簡約" -->


# <span class="slide-kind">Lean 導入</span>SKI項の入力と簡約

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Funtyped%2Flecture-02-combinators.lean)。

```lean
#eval oneStep ski[I a]
```

`ski[...]`では空白が適用を表し、適用は左結合である。

`oneStep`は一手で進める候補をすべて表示する。例題の出力は`["a"]`。

`\iota`の後にスペースキーを押すと、`ι`を入力できる。

---

<!-- header: "第2回 › 4. Leanでの検算 › 4.2 一手の簡約候補" -->


# <span class="slide-kind exercise">Lean 演習 4.2</span>一手の簡約候補

一手で進める候補を予想し、各行を`end Lecture02`の直前に入力せよ。

```lean
#eval oneStep ski[K (I a) b]
#eval oneStep ski[S I I a]
```

1問目の二つの候補を`ski[...]`に入れ、それぞれもう一手進めよ。2問目では、`a`が現れる場所を確かめよ。

---

# <span class="slide-kind answer">Lean 解答 4.2</span>一手の簡約候補

$K\,(I\,a)\,b$の候補は`["I a", "K a b"]`である。

- 外側の$K$を簡約すると$I\,a$になり、次の一手で$a$になる。
- 内側の$I$を簡約すると$K\,a\,b$になり、次の一手で$a$になる。

$S\,I\,I\,a$の候補は`["I a (I a)"]`である。$S$の規則によって、第3引数の$a$が二か所に現れる。

---

<!-- header: "第2回 › 4. Leanでの検算 › 4.3 イオタによる恒等関数" -->


# <span class="slide-kind exercise">Lean 演習 4.3</span>イオタによる恒等関数の構成

講義で作った$C$と$D$を使い、$D\,C\,C\,a$の結果を予想せよ。

```lean
#eval IO.println (reductionTrace 80 ski[{D} {C} {C} a])
```

`{D}`と`{C}`にはイオタで定義した項が入る。`reductionTrace`は外側、左、右の順に簡約箇所を探し、最初の箇所を簡約する。出力は最大80手である。

$S$が$a$を複製する手と、$K$が片方を捨てる手を探せ。

---

# <span class="slide-kind answer">Lean 解答 4.3</span>イオタによる恒等関数の構成

$D$は$S$に、$C$は$K$に簡約できる。手計算で確かめた$S\,K\,K\,a$と同じく、結果は$a$になる。

$$
S\,C\,C\,a \to C\,a\,(C\,a)
$$

Leanの表示では$C$がイオタの式に展開されている。この一手で$a$が二か所に現れ、最後の$K\,a\,(C\,a)\to a$で右側が捨てられる。

<!--
実演:
`untyped/`で`node lecture-demo.mjs`を実行すると、イオタ演習の簡約列を一手ずつ確認できる。
-->

---

<!-- header: "第2回 › まとめ" -->

# <span class="slide-kind">講義</span>第2回のまとめ

1. **コンビネータとSKI**　有限個の規則で引数の選択と複製を表した。
2. **λ項とSKI式の変換**　ブラケット抽象でλを除き、逆向きにはコンビネータの定義を展開した。
3. **イオタコンビネータ**　イオタと適用だけでSとKを組み立てた。
4. **Leanでの検算**　簡約候補を列挙し、イオタだけの式を簡約した。

次回は、この書き換えで真偽値やリストを組み立てる。

<!--
参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §§5.2–5.3. https://arxiv.org/abs/0804.3434
- Ben Lynn, Crazy L. https://theory.stanford.edu/~blynn/lambda/crazyl.html
-->
