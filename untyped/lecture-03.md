---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 第3回　真偽値・組・リスト
description: データに対して、どう処理するかを関数として渡す。
url: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-03.html
image: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-03-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 関数でデータを表す

第3回　真偽値・組・リスト

データに対して、どう処理するかを関数として渡す。

<!--
進行:
チャーチ数が操作と初期値を受け取ることを振り返る。今回は選択関数や畳み込みに用いる関数を渡して、真偽値、順序対、リストを使う。
-->

---

# <span class="slide-kind">講義</span>第2回の復習　組み合わせと選択

- $S$・$K$・$I$を適用で組み合わせ、それぞれの規則で簡約した。
- イオタと適用だけでも、$S$と$K$を組み立てられた。

$$
K\,a\,b \to a
$$

$K$は二つの候補から第1引数を選ぶ。第2引数を選ぶ関数も作れば、二つの選び方で真と偽を表せる。

<!--
進行:
第1引数を返す動きを確認してから、第2引数を返すにはλ項のどこを変えるかを聞く。真偽値の定義を示すときに答えを確認する。
-->

---

<!-- _header: "" -->

# 第3回の見通し

<div class="split">
<div>

## 今回理解したい点

- 真偽値、順序対、リストを関数で表し、それぞれの引数の役割を説明する
- 順序対を更新して前者関数を作り、自然数の減算に使う
- 右畳み込みでリストの合計と各要素の変換を行う

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 真偽値と分岐
2. 組と自然数の操作
3. リストと畳み込み
4. Leanでの検算

</aside>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第1章</p>

# 真偽値と分岐

- 1.1 チャーチブール
- 1.2 if式

---

<!-- header: "第3回 › 1. 真偽値と分岐 › 1.1 チャーチブール" -->


# <span class="slide-kind">講義</span>真偽値は二択

真偽値を、二つの候補から一つを選ぶ関数として表す。この表現を**チャーチブール**と呼ぶ。

$\mathrm{TRUE} \mathrel{:=} \lambda x.\lambda y.\,x$  
$\mathrm{FALSE} \mathrel{:=} \lambda x.\lambda y.\,y$

<!--
用語:
- チャーチ符号化 = Church encoding /tʃɝtʃ ɪnˈkoʊdɪŋ/
- チャーチブール = Church boolean /tʃɝtʃ ˈbuliən/
- 真 = true /tru/
- 偽 = false /fɔls/
-->

---

# <span class="slide-kind exercise">演習 1.1</span>真偽値による選択

<div class="split">
<div>
<div class="target-expr">

$\mathrm{TRUE}\,a\,b$  
$\mathrm{FALSE}\,a\,b$

</div>

それぞれどちらの候補が残るか、二手のβ簡約で確かめよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{TRUE} \mathrel{:=} \lambda x.\lambda y.\,x$  
$\mathrm{FALSE} \mathrel{:=} \lambda x.\lambda y.\,y$

</aside>
</div>

<!--
進行:
真と偽の定義を並べ、第1引数を代入する前に、本体がxとyのどちらを指すか予想させる。
-->

---

# <span class="slide-kind answer">解答 1.1</span>真偽値による選択（1）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{TRUE}\,a\,b$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda x.\lambda y.\,x)\,a\,b$

<span class="note">真の定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda y.\,a)\,b$</mark>

<span class="note">第1候補を$x$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$a$</mark>

<span class="note">第2候補を捨てる</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 1.1</span>真偽値による選択（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{FALSE}\,a\,b$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda x.\lambda y.\,y)\,a\,b$

<span class="note">偽の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda y.\,y)\,b$

<span class="note">本体に$x$がなく、第1候補を捨てる</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$b$</mark>

<span class="note">第2候補を$y$に代入</span>

</div>
</div>

---

<!-- header: "第3回 › 1. 真偽値と分岐 › 1.2 if式" -->


# <span class="slide-kind">講義</span>if式

条件の真偽値に二つの候補を渡す。
$$
\mathrm{IF} \mathrel{:=} \lambda b.\lambda t.\lambda f.\,b\,t\,f
$$
$t$が真の場合の候補、$f$が偽の場合の候補である。

以後、定義を展開した上でβ簡約をまとめるときは$\xrightarrow{\beta *}$と書く。

<!--
用語:
- if式 = if-expression /ɪf ɪkˈsprɛʃən/ (conditional expression /kənˈdɪʃənəl ɪkˈsprɛʃən/)
- 条件分岐 = conditional branching /kənˈdɪʃənəl ˈbræntʃɪŋ/
- 多段階簡約 = multi-step reduction /ˈmʌlti stɛp rɪˈdʌkʃən/
-->

---

# <span class="slide-kind exercise">演習 1.2</span>偽の場合のif式

<div class="split">
<div>
<div class="target-expr">

$\mathrm{IF}\,\mathrm{FALSE}\,u\,v$

</div>

条件が選ぶ候補を確かめよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{IF} \mathrel{:=} \lambda b.\lambda t.\lambda f.\,b\,t\,f$  
$\mathrm{FALSE} \mathrel{:=} \lambda x.\lambda y.\,y$

</aside>
</div>

<!--
進行:
条件・真の候補・偽の候補の順に、三つの引数へ丸を付けてもらう。解答では前半のif式への引数の受け渡しと、後半の真偽値による選択を分けて話す。
-->

---

# <span class="slide-kind answer">解答 1.2</span>偽の場合のif式（1）　条件の適用

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{IF}\,\mathrm{FALSE}\,u\,v$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda b.\lambda t.\lambda f.\,b\,t\,f)\,\mathrm{FALSE}\,u\,v$

<span class="note">if式の定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda t.\lambda f.\,\mathrm{FALSE}\,t\,f)\,u\,v$</mark>

<span class="note">条件$\mathrm{FALSE}$を$b$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda f.\,\mathrm{FALSE}\,u\,f)\,v$

<span class="note">真の場合の候補を$t$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\mathrm{FALSE}\,u\,v$</mark>

<span class="note">偽の場合の候補を$f$に代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 1.2</span>偽の場合のif式（2）　候補の選択

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{FALSE}\,u\,v$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda x.\lambda y.\,y)\,u\,v$

<span class="note">偽の定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda y.\,y)\,v$</mark>

<span class="note">第1候補を捨てる</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$v$</mark>

<span class="note">第2候補を返す</span>

</div>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第2章</p>

# 組と自然数の操作

- 2.1 順序対
- 2.2 前者関数
- 2.3 減算
- 2.4 0判定

---

<!-- header: "第3回 › 2. 組と自然数の操作 › 2.1 順序対" -->


# <span class="slide-kind">講義</span>順序対

順序対を表す関数は、取り出しに使う関数$k$を受け取り、要素$a$、$b$をこの順に$k$に渡す。
$$
\mathrm{PAIR} \mathrel{:=} \lambda a.\lambda b.\lambda k.\,k\,a\,b
$$
$\mathrm{TRUE}$と$\mathrm{FALSE}$を使えば、それぞれの要素を取り出せる。

$\mathrm{FST} \mathrel{:=} \lambda p.\,p\,\mathrm{TRUE}$  
$\mathrm{SND} \mathrel{:=} \lambda p.\,p\,\mathrm{FALSE}$

<!--
補足:
第1回で扱った順序対と同じように、二つの成分を順番付きで扱う。ここでは、成分に選択関数を適用するλ項で順序対を表す。`FST`と`SND`は、それぞれ第1成分と第2成分を取り出す関数であり、射影と呼ぶ。

用語:
- 順序対 = ordered pair /ˈɔrdɚd pɛr/
- チャーチ符号化した順序対 = Church-encoded pair /tʃɝtʃ ɪnˈkoʊdɪd pɛr/
- 射影 = projection /prəˈdʒɛkʃən/
- 第1射影 = first projection /fɝst prəˈdʒɛkʃən/
- 第2射影 = second projection /ˈsɛkənd prəˈdʒɛkʃən/
-->

---

# <span class="slide-kind exercise">演習 2.1</span>順序対の第2要素の取得

<div class="split">
<div>
<div class="target-expr">

$\mathrm{SND}\,(\mathrm{PAIR}\,a\,b)$

</div>

保持された二つの値のうち、どちらが残るか確かめよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{SND} \mathrel{:=} \lambda p.\,p\,\mathrm{FALSE}$  
$\mathrm{PAIR} \mathrel{:=} \lambda a.\lambda b.\lambda k.\,k\,a\,b$  
$\mathrm{FALSE} \mathrel{:=} \lambda x.\lambda y.\,y$

</aside>
</div>

<!--
進行:
順序対が受け取る選択関数kに何を渡すかを尋ねる。

補足:
選択関数は順序対の外から渡し、順序対は保持する二つの要素に選択関数を適用する。
-->

---

# <span class="slide-kind answer">解答 2.1</span>順序対の第2要素の取得（1）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{SND}\,(\mathrm{PAIR}\,a\,b)$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda p.\,p\,\mathrm{FALSE})\,(\mathrm{PAIR}\,a\,b)$

<span class="note">SNDの定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\mathrm{PAIR}\,a\,b)\,\mathrm{FALSE}$

<span class="note">順序対を$p$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="redex">$(\lambda u.\lambda v.\lambda k.\,k\,u\,v)\,a\,b\,\mathrm{FALSE}$</mark>

<span class="note">順序対の定義を展開</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 2.1</span>順序対の第2要素の取得（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$(\lambda u.\lambda v.\lambda k.\,k\,u\,v)\,a\,b\,\mathrm{FALSE}$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda v.\lambda k.\,k\,a\,v)\,b\,\mathrm{FALSE}$

<span class="note">第1要素を$u$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda k.\,k\,a\,b)\,\mathrm{FALSE}$

<span class="note">第2要素を$v$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\mathrm{FALSE}\,a\,b$</mark>

<span class="note">選択関数を$k$に代入</span>

</div>
</div>

$\mathrm{FALSE}$が第2引数を選ぶため、$b$が残る。

---

<!-- header: "第3回 › 2. 組と自然数の操作 › 2.2 前者関数" -->


# <span class="slide-kind">講義</span>直前の値の保持

チャーチ数を使って順序対を更新する。初期状態は$(0,0)$。各手で第2要素を第1要素に移し、第2要素を1増やす。
$$
(0,0)\to(0,1)\to(1,2)\to(2,3)\to\cdots
$$
通常の整数で状態だけを書いた。$n$回更新したときの第1要素が、求めたい値である。

<!--
進行:
表を板書する場合は、列名を「一つ前」「現在」とする。各手で現在の値を一つ前の列に移し、現在の値だけを1増やす。

補足:
入力が0の場合も前者関数が0を返すように、初期状態を(0,0)とする。
-->

---

# <span class="slide-kind">講義</span>前者関数の定義

$\mathrm{SUCC}$は関数$f$の適用を1回増やす。
$$
\mathrm{SUCC} \mathrel{:=} \lambda n.\lambda f.\lambda x.\,f\,(n\,f\,x)
$$
$\mathrm{STEP}$は順序対を1回更新する。
$$
\mathrm{STEP} \mathrel{:=} \lambda p.\,\mathrm{PAIR}\,(\mathrm{SND}\,p)\,(\mathrm{SUCC}\,(\mathrm{SND}\,p))
$$
初期状態と、更新後の第1要素を返す関数を定義する。
$$
\mathrm{START} \mathrel{:=} \mathrm{PAIR}\,\overline{0}\,\overline{0},\qquad \mathrm{PRED} \mathrel{:=} \lambda n.\,\mathrm{FST}\,(n\,\mathrm{STEP}\,\mathrm{START})
$$

<!--
用語:
- 後者関数 = successor function /səkˈsɛsɚ ˈfʌŋkʃən/
- 前者関数 = predecessor function /ˈprɛdəˌsɛsɚ ˈfʌŋkʃən/
-->


---

# <span class="slide-kind exercise">演習 2.2</span>3の前者

<div class="split">
<div>
<div class="target-expr">

$\mathrm{PRED}\,\overline{3}$

</div>

状態を一手ずつ書き、第1要素を読み取れ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$(a,b)\mapsto(b,b+1)$

初期状態は$(0,0)$。3回更新し、第1要素を選ぶ。

</aside>
</div>

<!--
進行:
まず通常の整数で3回分の状態遷移を書いてもらう。第2要素を答えた場合は、求める値が現在の値か、その一つ前の値かを尋ねる。
-->

---

# <span class="slide-kind answer">解答 2.2</span>3の前者（1）　引数の代入

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{PRED}\,\overline{3}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda n.\,\mathrm{FST}\,(n\,\mathrm{STEP}\,\mathrm{START}))\,\overline{3}$

<span class="note">前者関数の定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\mathrm{FST}\,(\overline{3}\,\mathrm{STEP}\,\mathrm{START})$</mark>

<span class="note">チャーチ数3を$n$に代入</span>

</div>
</div>

次はチャーチ数3を展開し、更新の入れ子を求める。

---

# <span class="slide-kind answer">解答 2.2</span>3の前者（2）　チャーチ数の展開

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{FST}\,(\overline{3}\,T\,P)$

<span class="note">前ページの式（略記）</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\mathrm{FST}\,((\lambda f.\lambda x.\,f\,(f\,(f\,x)))\,T\,P)$

<span class="note">チャーチ数3を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\mathrm{FST}\,((\lambda x.\,T\,(T\,(T\,x)))\,P)$</mark>

<span class="note">更新を三つの$f$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\mathrm{FST}\,(T\,(T\,(T\,P)))$</mark>

<span class="note">初期状態を$x$に代入</span>

</div>
</div>

$T\mathrel{:=}\mathrm{STEP},\quad P\mathrel{:=}\mathrm{START}$。次は内側の更新から追う。

---

# <span class="slide-kind answer">解答 2.2</span>3の前者（3）　状態の推移

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$(0,0)$

<span class="note">初期状態。左が一つ前、右が現在</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$(0,1)$

<span class="note">右の0を左へ移し、右を1増やす</span>

</div>
<div class="step">

<span class="arrow">$\to$</span>

$(1,2)$

<span class="note">右の1を左へ移し、右を1増やす</span>

</div>
<div class="step key">

<span class="arrow">$\to$</span>

<mark class="redex">$(2,3)$</mark>

<span class="note">右の2を左へ移し、右を1増やす</span>

</div>
</div>

$\mathrm{FST}\,(\mathrm{PAIR}\,\overline{2}\,\overline{3})$は第1要素の$\overline{2}$を返す。0回なら初期状態の第1要素$\overline{0}$が残る。

---

<!-- header: "第3回 › 2. 組と自然数の操作 › 2.3 減算" -->


# <span class="slide-kind">講義</span>自然数の減算

引く数を、前者関数の適用回数として使う。
$$
\mathrm{SUB} \mathrel{:=} \lambda m.\lambda n.\,n\,\mathrm{PRED}\,m
$$
0で下げ止まるので、この定義は$\max(m-n,0)$を返す。

<!--
用語:
- 0を下限とする減算 = truncated subtraction /ˈtrʌŋkeɪtɪd səbˈtrækʃən/ (monus /ˈmoʊnəs/〈読みの目安〉)
-->

---

# <span class="slide-kind exercise">演習 2.3</span>0を下限とする減算

<div class="split">
<div>
<div class="target-expr">

$\mathrm{SUB}\,\overline{2}\,\overline{3}$

</div>

前者関数の適用を一手ずつ追え。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{SUB} \mathrel{:=} \lambda m.\lambda n.\,n\,\mathrm{PRED}\,m$

$\mathrm{PRED}\,\overline{0}\xrightarrow{\beta *}\overline{0}$

正のチャーチ数に前者を適用すると1減る。

</aside>
</div>

<!--
進行:
最初の説明では通常の整数として2、1、0、0を並べてもよい。その後、右欄の前者関数の規則と対応させて、三度目も0にとどまる理由を聞く。
-->

---

# <span class="slide-kind answer">解答 2.3</span>0を下限とする減算（1）　引数の代入

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{SUB}\,\overline{2}\,\overline{3}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda m.\lambda n.\,n\,\mathrm{PRED}\,m)\,\overline{2}\,\overline{3}$

<span class="note">減算の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda n.\,n\,\mathrm{PRED}\,\overline{2})\,\overline{3}$

<span class="note">引かれる数を$m$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\overline{3}\,\mathrm{PRED}\,\overline{2}$</mark>

<span class="note">引く数を$n$に代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 2.3</span>0を下限とする減算（2）　チャーチ数の展開

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\overline{3}\,P\,\overline{2}$

<span class="note">前ページの式（略記）</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\lambda x.\,f\,(f\,(f\,x)))\,P\,\overline{2}$

<span class="note">チャーチ数3を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda x.\,P\,(P\,(P\,x)))\,\overline{2}$</mark>

<span class="note">前者関数を三つの$f$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$P\,(P\,(P\,\overline{2}))$</mark>

<span class="note">チャーチ数2を$x$に代入</span>

</div>
</div>

$P\mathrel{:=}\mathrm{PRED}$。続いて前者関数を内側から適用する。

---

# <span class="slide-kind answer">解答 2.3</span>0を下限とする減算（3）　前者関数の適用

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{PRED}\,(\mathrm{PRED}\,(\mathrm{PRED}\,\overline{2}))$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{PRED}\,(\mathrm{PRED}\,\overline{1})$

<span class="note">一番内側で2から1へ</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="redex">$\mathrm{PRED}\,\overline{0}$</mark>

<span class="note">残った内側で1から0へ</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="changed">$\overline{0}$</mark>

<span class="note">外側では0のまま</span>

</div>
</div>

各行で、いま求められる一つの前者関数の結果を内側から使った。

---

<!-- header: "第3回 › 2. 組と自然数の操作 › 2.4 0判定" -->


# <span class="slide-kind">講義</span>チャーチ数の0判定


$$
\mathrm{ISZERO} \mathrel{:=} \lambda n.\,n\,(\lambda u.\,\mathrm{FALSE})\,\mathrm{TRUE}
$$
繰り返す操作は、引数を捨てて偽を返す。$\overline{0}$はこの操作を一度も使わず、初期値の真を返す。

<!--
用語:
- 0判定 = zero test /ˈzɪroʊ tɛst/ (is-zero predicate /ɪz ˈzɪroʊ ˈprɛdɪkət/)
-->

---

# <span class="slide-kind exercise">演習 2.4</span>0判定で残る値

<div class="split">
<div>
<div class="target-expr">

$\mathrm{ISZERO}\,\overline{0}$  
$\mathrm{ISZERO}\,\overline{2}$

</div>

それぞれの結果を求めよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\begin{aligned}\mathrm{ISZERO}&\mathrel{:=}\lambda n.\,n\,g\,\mathrm{TRUE}\\ g&\mathrel{:=}\lambda u.\,\mathrm{FALSE}\end{aligned}$

チャーチ数は操作を指定回数だけ適用する。

</aside>
</div>

<!--
進行:
入力が0の場合は「操作を一度も適用しないと、何が残るか」と問う。入力が正の場合は「操作を一度以上適用すると、最後に何が残るか」と問う。

補足:
入力が0なら初期値の真が残る。入力が正なら、最後に適用した関数が引数を捨てて偽を返す。
-->

---

# <span class="slide-kind answer">解答 2.4</span>0判定で残る値（1）　0回の場合

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{ISZERO}\,\overline{0}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda n.\,n\,g\,\mathrm{TRUE})\,\overline{0}$

<span class="note">0判定の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\overline{0}\,g\,\mathrm{TRUE}$

<span class="note">対象の数を$n$に代入</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\lambda x.\,x)\,g\,\mathrm{TRUE}$

<span class="note">チャーチ数0を展開</span>

</div>
</div>

$g\mathrel{:=}\lambda u.\,\mathrm{FALSE}$と略記した。次にこの操作が使われるかを見る。

---

# <span class="slide-kind answer">解答 2.4</span>0判定で残る値（2）　真

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$(\lambda f.\lambda x.\,x)\,g\,\mathrm{TRUE}$

<span class="note">前ページの式</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda x.\,x)\,\mathrm{TRUE}$</mark>

<span class="note">操作$g$を捨てる</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\mathrm{TRUE}$</mark>

<span class="note">初期値を$x$に代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 2.4</span>0判定で残る値（3）　2回の場合

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{ISZERO}\,\overline{2}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda n.\,n\,g\,\mathrm{TRUE})\,\overline{2}$

<span class="note">0判定の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\overline{2}\,g\,\mathrm{TRUE}$

<span class="note">対象の数を$n$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="redex">$(\lambda f.\lambda x.\,f\,(f\,x))\,g\,\mathrm{TRUE}$</mark>

<span class="note">チャーチ数2を展開</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 2.4</span>0判定で残る値（4）　偽

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$(\lambda f.\lambda x.\,f\,(f\,x))\,g\,\mathrm{TRUE}$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda x.\,g\,(g\,x))\,\mathrm{TRUE}$

<span class="note">操作$g$を$f$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$g\,(g\,\mathrm{TRUE})$

<span class="note">初期値を$x$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="redex">$(\lambda u.\,\mathrm{FALSE})\,(g\,\mathrm{TRUE})$</mark>

<span class="note">外側の$g$だけを展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\mathrm{FALSE}$</mark>

<span class="note">外側の抽象が引数を捨てる</span>

</div>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第3章</p>

# リストと畳み込み

- 3.1 チャーチリスト
- 3.2 sumとmap

---

<!-- header: "第3回 › 3. リストと畳み込み › 3.1 チャーチリスト" -->


# <span class="slide-kind">講義</span>チャーチリスト

空リストの結果$z$と、先頭と残りの結果を合成する操作$c$を渡す。
$$
\mathrm{NIL} \mathrel{:=} \lambda c.\lambda z.\,z
$$

$$
\mathrm{CONS} \mathrel{:=} \lambda h.\lambda t.\lambda c.\lambda z.\,c\,h\,(t\,c\,z)
$$
$h$は先頭、$t$は残りのリスト。$t\,c\,z$が残りを処理した結果である。

<!--
用語:
- チャーチリスト = Church-encoded list /tʃɝtʃ ɪnˈkoʊdɪd lɪst/ (Church list /tʃɝtʃ lɪst/)
- 空リスト = empty list /ˈɛmpti lɪst/
- 先頭 = head /hɛd/
- 残り = tail /teɪl/
- 空リストの構成子 = nil /nɪl/
- 要素の追加 = cons /kɑnz/, /kɑns/
-->

---

# <span class="slide-kind">講義</span>空リストの畳み込み

$$
\begin{aligned}
\mathrm{NIL}\,c\,z
&\equiv_{\mathrm{def}}(\lambda d.\lambda e.\,e)\,c\,z\\
&\xrightarrow{\beta}(\lambda e.\,e)\,z\\
&\xrightarrow{\beta}z
\end{aligned}
$$
空リストでは操作$c$が捨てられ、初期値$z$が残る。

<!--
補足:
定義の束縛変数名c、zは、外から渡す引数c、zと重なる。出現を区別するため、定義を展開するときに束縛変数名をd、eにα変換する。
-->

---

# <span class="slide-kind">講義</span>空でないリストの畳み込み

$$
\begin{aligned}
(\mathrm{CONS}\,h\,t)\,c\,z
&\equiv_{\mathrm{def}}(\lambda a.\lambda b.\lambda d.\lambda e.\,d\,a\,(b\,d\,e))\,h\,t\,c\,z\\
&\xrightarrow{\beta}(\lambda b.\lambda d.\lambda e.\,d\,h\,(b\,d\,e))\,t\,c\,z\\
&\xrightarrow{\beta}(\lambda d.\lambda e.\,d\,h\,(t\,d\,e))\,c\,z\\
&\xrightarrow{\beta}(\lambda e.\,c\,h\,(t\,c\,e))\,z\\
&\xrightarrow{\beta}c\,h\,(t\,c\,z)
\end{aligned}
$$
上から順に、先頭$h$、残り$t$、操作$c$、初期値$z$を渡した。

<!--
補足:
定義の束縛変数名h、t、c、zは、外から渡す引数h、t、c、zと重なる。出現を区別するため、定義を展開するときに束縛変数名をa、b、d、eにα変換する。
-->

---

# <span class="slide-kind exercise">演習 3.1</span>2要素リストの畳み込み

<div class="split">
<div>
<div class="target-expr">

$[a,b]\,c\,z$

</div>

定義から、$c$の適用の入れ子を求めよ。

角括弧はリストの略記とする。

$[]\mathrel{:=}\mathrm{NIL}$  
$[x]\mathrel{:=}\mathrm{CONS}\,x\,\mathrm{NIL}$  
$[a,b]\mathrel{:=}\mathrm{CONS}\,a\,[b]$

</div>
<aside class="ref-box">
<h2 class="ref-title">使う性質</h2>

$\mathrm{NIL}\,c\,z\xrightarrow{\beta *}z$  
$(\mathrm{CONS}\,h\,t)\,c\,z\xrightarrow{\beta *}c\,h\,(t\,c\,z)$

</aside>
</div>

<!--
進行:
まず最も外側のリストの先頭と残りを囲んでもらう。入れ子ができたら、内側の空リストに何を渡したかを確認する。

補足:
この演習では簡約順序を固定しない。評価戦略は第4回で扱う。
-->

---

# <span class="slide-kind answer">解答 3.1</span>2要素リストの畳み込み

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$(\mathrm{CONS}\,a\,(\mathrm{CONS}\,b\,\mathrm{NIL}))\,c\,z$

<span class="note">2要素リスト</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$c\,a\,((\mathrm{CONS}\,b\,\mathrm{NIL})\,c\,z)$

<span class="note">先頭と、残りを処理した結果</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="redex">$c\,a\,(c\,b\,(\mathrm{NIL}\,c\,z))$</mark>

<span class="note">残りにも同じ操作</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="changed">$c\,a\,(c\,b\,z)$</mark>

<span class="note">空リストで初期値</span>

</div>
</div>

リストの構造に沿って、空リストと先頭の追加の二つの場合を処理する。

---

<!-- header: "第3回 › 3. リストと畳み込み › 3.2 sumとmap" -->


# <span class="slide-kind">講義</span>構造に沿った処理　sumとmap

空リストで返す値と、先頭の要素と残りの畳み込み結果を組み合わせる関数を渡す。これを**右畳み込み**と呼ぶ。
$$
\mathrm{SUM} \mathrel{:=} \lambda \ell.\,\ell\,\mathrm{ADD}\,\overline{0}
$$
sumは0から始め、先頭を足す。
$$
\mathrm{MAP} \mathrel{:=} \lambda g.\lambda \ell.\,\ell\,(\lambda h.\lambda r.\,\mathrm{CONS}\,(g\,h)\,r)\,\mathrm{NIL}
$$
mapは空リストから始め、変換した先頭を追加する。

<!--
用語:
- 右畳み込み = right fold /raɪt foʊld/ (foldr /foʊld ɑr/)
- 構造的再帰 = structural recursion /ˈstrʌktʃɚəl rɪˈkɝʒən/
- 合計 = sum /sʌm/
- 要素ごとの変換 = map /mæp/
-->

---

# <span class="slide-kind exercise">演習 3.2</span>リストに対するsumとmap

<div class="split">
<div>
<div class="target-expr">

$\mathrm{SUM}\,[\overline{1},\overline{2}]$  
$\mathrm{MAP}\,\mathrm{SUCC}\,[\overline{1},\overline{2}]$

</div>

それぞれ右から畳み込め。角括弧は$\mathrm{CONS}$と$\mathrm{NIL}$によるリストの略記である。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{SUM} \mathrel{:=} \lambda \ell.\,\ell\,\mathrm{ADD}\,\overline{0}$

$z\mathrel{:=}\mathrm{NIL}$  
$c\mathrel{:=}\lambda h.\lambda r.\,\mathrm{CONS}\,(g\,h)\,r$

mapでは$g$に$\mathrm{SUCC}$を代入し、この$c$と$z$を渡す。

</aside>
</div>

<!--
進行:
まずsumの簡約を求めてもらう。次に、mapでは空リストを初期値とし、操作も加算から要素の変換と追加に変わることを確認する。

補足:
mapは内側の畳み込み結果の先頭に変換済みの要素を追加するため、元のリストの順序が保たれる。
-->

---

# <span class="slide-kind answer">解答 3.2</span>sum（1）　加算の指定

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{SUM}\,[\overline{1},\overline{2}]$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda \ell.\,\ell\,\mathrm{ADD}\,\overline{0})\,[\overline{1},\overline{2}]$

<span class="note">sumの定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$[\overline{1},\overline{2}]\,\mathrm{ADD}\,\overline{0}$</mark>

<span class="note">リストを$\ell$に代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{ADD}\,\overline{1}\,([\overline{2}]\,\mathrm{ADD}\,\overline{0})$

<span class="note">先頭の1と残りに分ける</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{ADD}\,\overline{1}\,(\mathrm{ADD}\,\overline{2}\,([]\,\mathrm{ADD}\,\overline{0}))$

<span class="note">残りから2を取り出す</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.2</span>sum（2）　内側からの加算

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{ADD}\,\overline{1}\,(\mathrm{ADD}\,\overline{2}\,([]\,\mathrm{ADD}\,\overline{0}))$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{ADD}\,\overline{1}\,(\mathrm{ADD}\,\overline{2}\,\overline{0})$

<span class="note">空リストで初期値の0</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="redex">$\mathrm{ADD}\,\overline{1}\,\overline{2}$</mark>

<span class="note">内側の加算で2を得る</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="changed">$\overline{3}$</mark>

<span class="note">外側の加算で3を得る</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.2</span>map（1）　変換の指定

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{MAP}\,\mathrm{SUCC}\,[\overline{1},\overline{2}]$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda g.\lambda \ell.\,\ell\,C_g\,\mathrm{NIL})\,\mathrm{SUCC}\,[\overline{1},\overline{2}]$

<span class="note">mapの定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda \ell.\,\ell\,C_{\mathrm{SUCC}}\,\mathrm{NIL})\,[\overline{1},\overline{2}]$

<span class="note">変換を$g$に代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$[\overline{1},\overline{2}]\,C_{\mathrm{SUCC}}\,\mathrm{NIL}$</mark>

<span class="note">リストを$\ell$に代入</span>

</div>
</div>

$C_g\mathrel{:=}\lambda h.\lambda r.\,\mathrm{CONS}\,(g\,h)\,r$は、変換した先頭を処理済みの残りに追加する操作である。

---

# <span class="slide-kind answer">解答 3.2</span>map（2）　空リストからの再構成

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$[\overline{1},\overline{2}]\,C\,\mathrm{NIL}$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$C\,\overline{1}\,([\overline{2}]\,C\,\mathrm{NIL})$

<span class="note">先頭の1を取り出す</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$C\,\overline{1}\,(C\,\overline{2}\,([]\,C\,\mathrm{NIL}))$

<span class="note">残りの先頭から2を取り出す</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="redex">$C\,\overline{1}\,(C\,\overline{2}\,\mathrm{NIL})$</mark>

<span class="note">空リストで初期値を得る</span>

</div>
</div>

$C\mathrel{:=}C_{\mathrm{SUCC}}$と略記した。次に内側の$C$から適用する。

---

# <span class="slide-kind answer">解答 3.2</span>map（3）　内側の要素の追加

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$C\,\overline{1}\,(C\,\overline{2}\,\mathrm{NIL})$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$C\,\overline{1}\,(\mathrm{CONS}\,(\mathrm{SUCC}\,\overline{2})\,\mathrm{NIL})$

<span class="note">内側の$C$を適用</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$C\,\overline{1}\,[\mathrm{SUCC}\,\overline{2}]$

<span class="note">1要素リストの略記にする</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$C\,\overline{1}\,[\overline{3}]$

<span class="note">内側の後者関数で3を得る</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.2</span>map（4）　外側の要素の追加

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$C\,\overline{1}\,[\overline{3}]$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{CONS}\,(\mathrm{SUCC}\,\overline{1})\,[\overline{3}]$

<span class="note">外側の$C$に1を渡す。残りは$[\overline{3}]$</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="redex">$[\mathrm{SUCC}\,\overline{1},\overline{3}]$</mark>

<span class="note">2要素リストの略記にする</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="changed">$[\overline{2},\overline{3}]$</mark>

<span class="note">外側の後者関数で2を得る</span>

</div>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第4章</p>

# Leanでの検算

- 4.1 リストの表示
- 4.2 sumとmap
- 4.3 加算と合計の順序

---

<!-- header: "第3回 › 4. Leanでの検算 › 4.1 リストの表示" -->


# <span class="slide-kind">Lean 導入</span>チャーチリストの表示

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Funtyped%2Flecture-03-church-list.lean)。

`nil`、`cons`、`sum`の右辺は、講義の$\mathrm{NIL}$、$\mathrm{CONS}$、$\mathrm{SUM}$と同じλ項である。例題の`xs`は`cons one (cons two nil)`である。

```lean
#eval toNatList xs
```

この行にカーソルを置くと、結果欄に`[1, 2]`が出る。`toNatList`は各チャーチ数をLeanの自然数に変換して表示するために使う。

---

<!-- header: "第3回 › 4. Leanでの検算 › 4.2 sumとmap" -->


# <span class="slide-kind exercise">Lean 演習 4.2</span>sumとmapの検算

第3回で求めた$\mathrm{SUM}\,[\overline{1},\overline{2}]$と$\mathrm{MAP}\,\mathrm{SUCC}\,[\overline{1},\overline{2}]$の結果を思い出し、次の行を`end Lecture03`の直前に入力せよ。

```lean
#eval toNat (sum xs)
#eval toNatList (map succ xs)
```

各結果を手計算と照合せよ。要素の順序はどうなるか。

---

# <span class="slide-kind answer">Lean 解答 4.2</span>sumとmapの検算

- `sum xs`は$1+(2+0)=3$になる。
- `map succ xs`は、各要素に1を足した`[2, 3]`になる。要素の順序は保たれる。

`cons (g h) t`を`c`と`z`で畳み込むと、`c (g h) (t c z)`になる。`t`は残りのリストであり、下の`r`はその畳み込み結果である。

```lean
λ g. λ l. λ c. λ z. l (λ h. λ r. c (g h) r) z
```

---

<!-- header: "第3回 › 4. Leanでの検算 › 4.3 加算と合計の順序" -->


# <span class="slide-kind exercise">Lean 演習 4.3</span>加算と合計の順序

チャーチ数のリスト$[\overline{1},\overline{2},\overline{3}]$を`cons`と`nil`で作れ。次の二つの手順で結果を予想し、Leanで確かめよ。

1. `map succ`で各要素に1を足してから、`sum`で合計する。
2. `sum`で合計してから、結果に`succ`を一度適用する。

リストの長さが$n$のとき、二つの結果の差はどうなるか。空リストの場合も考えよ。

---

# <span class="slide-kind answer">Lean 解答 4.3</span>加算と合計の順序

```lean
def ys : ChurchList := cons one (cons two (cons three nil))
#eval toNat (sum (map succ ys))
#eval toNat (succ (sum ys))
```

一つ目は$2+3+4=9$、二つ目は$(1+2+3)+1=7$になる。

元の合計を$s$とすると、結果は順に$s+n$と$s+1$である。一つ目から二つ目を引いた差は$n-1$。空リストでは結果が順に$0$と$1$なので、差は$-1$になる。

---

<!-- header: "第3回 › まとめ" -->

# <span class="slide-kind">講義</span>第3回のまとめ

1. **真偽値と分岐**　チャーチブールは二つの候補から一つを選ぶ。
2. **組と自然数の操作**　順序対を使って前者関数を作り、減算と0判定を定義した。
3. **リストと畳み込み**　右畳み込みでリストの合計と各要素の変換を表した。
4. **Leanでの検算**　sumとmapを検算し、加算と合計の順序を比べた。

次回は、リストの構造で決まる処理から、関数自身を呼び出す再帰へ進む。

<!--
参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §§3.1–3.4. https://arxiv.org/abs/0804.3434
-->
