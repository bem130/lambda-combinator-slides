---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
title: 第1回　λ計算と自然数
description: 書き換えの規則から出発し、自然数の加算と乗算を組み立てる。
url: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-01.html
image: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-01-ogp.png
style: |
  section .mapping-row {
    display: flex;
    gap: 20px;
    margin-block: 12px;
  }

  section .mapping-card {
    --mapping-scale: 1.5;
    background: var(--slide-panel);
    border: 1px solid var(--slide-border);
    border-radius: 6px;
    flex: 1;
    margin: 0;
    min-width: 0;
    padding: 12px 10px 6px;
    text-align: center;
  }

  section .mapping-row:has(> .mapping-card:nth-child(3)) > .mapping-card {
    --mapping-scale: 1.4;
  }

  section .mapping-card figcaption {
    color: var(--slide-text);
    font-size: 0.83em;
    font-weight: 700;
    margin: 0 0 4px;
  }

  section .mapping-card figcaption p {
    margin: 0;
  }

  section .mapping-head {
    color: var(--slide-muted);
    display: flex;
    font-size: 0.86em;
    justify-content: space-between;
    margin-inline: auto;
    width: calc(208px * var(--mapping-scale));
  }

  section .mapping-stage {
    height: calc(124px * var(--mapping-scale));
    margin-inline: auto;
    position: relative;
    width: calc(240px * var(--mapping-scale));
  }

  section .mapping-node {
    background: #19222f;
    border: 1px solid var(--slide-border);
    border-radius: 5px;
    font-size: calc(0.78em * var(--mapping-scale));
    line-height: 1.2;
    position: absolute;
    top: calc(var(--y) * var(--mapping-scale));
    transform: translateY(-50%);
    width: calc(48px * var(--mapping-scale));
  }

  section .mapping-in { left: calc(18px * var(--mapping-scale)); }
  section .mapping-out { right: calc(18px * var(--mapping-scale)); }

  section .mapping-arrow {
    background: var(--slide-accent);
    color: var(--slide-accent);
    height: 4px;
    left: calc(72px * var(--mapping-scale));
    position: absolute;
    top: calc(var(--y) * var(--mapping-scale));
    transform: rotate(var(--angle));
    transform-origin: left center;
    width: calc(var(--length) * var(--mapping-scale));
  }

  section .mapping-arrow::after {
    border-bottom: 8px solid transparent;
    border-left: 12px solid currentColor;
    border-top: 8px solid transparent;
    content: "";
    position: absolute;
    right: 0;
    top: 50%;
    transform: translateY(-50%);
  }

  section .mapping-added {
    background: #ffcc70;
    color: #ffcc70;
  }

  section .mapping-y20 { --y: 20px; }
  section .mapping-y41 { --y: 41px; }
  section .mapping-y62 { --y: 62px; }
  section .mapping-y83 { --y: 83px; }
  section .mapping-y104 { --y: 104px; }
  section .mapping-angle-m41p2 { --angle: -41.2deg; --length: 127.6px; }
  section .mapping-angle-m33p3 { --angle: -33.3deg; --length: 114.8px; }
  section .mapping-angle-12p3 { --angle: 12.3deg; --length: 98.3px; }
  section .mapping-angle-23p6 { --angle: 23.6deg; --length: 104.8px; }
  section .mapping-angle-33p3 { --angle: 33.3deg; --length: 114.8px; }
  section .mapping-angle-41p2 { --angle: 41.2deg; --length: 127.6px; }
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# 計算とは何か

第1回　λ計算と自然数

書き換えの規則から出発し、自然数の加算と乗算を組み立てる。

<!--
進行:
最初に「今朝、何かを計算した人はいるか」と聞く。挙がった例から、入力・出力・計算手順を確認する。機体データの換算やセンサー値の補正も例にできる。
-->

---

<!-- _header: "" -->

# シリーズの全体像

1. **λ計算と自然数**　関数の適用回数で自然数を表す。
2. **SKIとイオタ**　閉じたλ項をコンビネータの適用で表す。
3. **真偽値・組・リスト**　関数でデータと処理を表す。
4. **評価戦略と再帰**　簡約順序を選び、再帰を組み立てる。

---

<!-- _header: "" -->

# 第1回の見通し

<div class="split">
<div>

## 今回理解したい点

- 入力と出力の対応から関数を定義し、計算を式の書き換えとして表す
- β簡約で引数を代入し、α変換で変数の捕獲を避ける
- 関数の適用回数で自然数を表し、加算と乗算を組み立てる

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 関数と計算
2. λ計算の規則
3. チャーチ数と演算
4. Leanでの検算

</aside>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第1章</p>

# 関数と計算

- 1.1 関数の定義
- 1.2 式の書き換えとしての計算

---

<!-- header: "第1回 › 1. 関数と計算 › 1.1 関数の定義" -->


# <span class="slide-kind">講義</span>関数への入力と出力

関数$f$に$3$を入力すると$4$が返る。
$$
f(x) \mathrel{:=} x+1 \qquad f(3)=4
$$
入力と出力の組として、この対応を$(3,4)$と書ける。

<!--
補足:
「関数」には「函数」という表記もある。戦後、当用漢字表にない「函」を同音の「関」に替える案が数学用語の整理で示された。

参考:
- 日本数学会「年表」『数学』30巻2号、p. 154（1947年の項）。https://www.mathsoc.jp/assets/pdf/overview/history/1977/sugaku3002149.pdf#page=6
-->

---

# <span class="slide-kind">講義</span>入力と出力の組

<div class="split wide-target">
<div>

定義域$A$は入力の集合、終域$B$は出力の候補の集合である。
$$A\mathrel{:=}\{0,1\},\quad B\mathrel{:=}\{0,1,2\}$$
直積$A\times B$には、入力と出力候補を組にした順序対がすべて入る。
$$
\begin{aligned}
A\times B=\{&(0,0),(0,1),(0,2),\\
             &(1,0),(1,1),(1,2)\}
\end{aligned}
$$

</div>
<div>

<figure class="mapping-card" role="img" aria-label="直積から選んだ順序対。入力は0、1。出力の候補は0、1、2。0から1、1から2への矢印。">
<figcaption>

選んだ組 $(0,1)$、$(1,2)$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y83 mapping-angle-12p3"></span>
</div>
</figure>

</div>
</div>

<!--
進行:
順序対の第1成分を左の入力、第2成分を右の出力候補として読み、選んだ組に矢印を引く。たとえば(0,2)が直積に含まれていても、関係に含める順序対は別に選ぶことを確認する。

補足:
集合では{1,2}と{2,1}は等しいが、順序対(1,2)と(2,1)は異なる。成分を順に並べたものを組またはタプルと呼び、2成分の組を順序対と呼ぶ。直積集合A×Bは、第1成分をAから、第2成分をBから選んでできる順序対すべての集合である。

用語:
- 定義域 = domain /doʊˈmeɪn/
- 終域 = codomain /ˌkoʊdoʊˈmeɪn/
- 直積 = Cartesian product /kɑrˈtiʒən ˈprɑdəkt/
- 順序対 = ordered pair /ˈɔrdɚd pɛr/
-->

---

# <span class="slide-kind">講義</span>関数を定める二つの条件

対応を表す関係を$R\subseteq A\times B$とする。関数を$(A,B,R)$という三つ組で表すとき、$R$は次を満たす。

1. **全域性**　どの入力にも出力がある。
2. **一意性**　同じ入力に対応する出力は一つに決まる。
$$
\forall a\in A,\quad \exists!\,b\in B\ \text{ such that }\ (a,b)\in R
$$

<!--
補足:
二つの集合A、Bの間の関係は、直積集合A×Bの部分集合である。各入力に出力がちょうど一つ対応する関係Rが、関数(A,B,R)のグラフになる。

用語:
- 関係 = relation /rɪˈleɪʃən/
- 全域性 = totality /toʊˈtæləti/
- 一意性 = uniqueness /juˈniknəs/
-->


---

# <span class="slide-kind exercise">演習 1.1-1</span>関数になる対応

<div class="mapping-row">

<figure class="mapping-card" role="img" aria-label="R1。入力は0、1。出力の候補は0、1、2。0から1、1から2への矢印。">
<figcaption>

$R_1=\{(0,1),(1,2)\}$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y83 mapping-angle-12p3"></span>
</div>
</figure>

<figure class="mapping-card" role="img" aria-label="R2。入力は0、1。出力の候補は0、1、2。0から1、0から2への矢印。">
<figcaption>

$R_2=\{(0,1),(0,2)\}$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y41 mapping-angle-33p3"></span>
</div>
</figure>

</div>

各入力から出る矢印を数えよ。どちらが$A\to B$の関数を表すか。全域性と一意性をそれぞれ確かめよ。

<!--
進行:
まず30秒ほど待つ。迷っている場合は、各候補について入力0と入力1から出る矢印を数えてもらう。答え合わせでは、出力がない場合は全域性の要件を、出力が二つある場合は一意性の要件を満たさないことを確認する。
-->

---

# <span class="slide-kind answer">解答 1.1-1</span>関数になる対応

$R_1$は$0\mapsto 1,\ 1\mapsto 2$の対応で、全域性と一意性を満たす。

$R_2$は$1$の出力がなく、$0$の出力が二つある。どちらの条件も満たさない。

---

# <span class="slide-kind">講義</span>部分関数と未定義

各入力の出力が**高々一つ**の対応を**部分関数**と呼び、$A\rightharpoonup B$と書く。出力がない入力では値が**未定義**である。

<div class="mapping-row">

<figure class="mapping-card" role="img" aria-label="R1。入力は0、1。出力の候補は0、1、2。0から1、1から2への矢印。">
<figcaption>

全域関数 $R_1$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y83 mapping-angle-12p3"></span>
</div>
</figure>

<figure class="mapping-card" role="img" aria-label="R3。入力は0、1。出力の候補は0、1、2。0から1への矢印。">
<figcaption>

部分関数 $R_3=\{(0,1)\}$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
</div>
</figure>

<figure class="mapping-card" role="img" aria-label="R2。入力は0、1。出力の候補は0、1、2。0から1、0から2への矢印。">
<figcaption>

一意性に反する $R_2$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">1</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y41 mapping-angle-33p3"></span>
</div>
</figure>

</div>

$R_3$で入力を値が定まる$\{0\}$に限れば、その集合上の全域関数になる。

<!--
進行:
R3とR2の入力1を見比べる。どちらも出力がない。次に入力0を見比べ、二つの出力を持つR2だけが一意性に反することを確認する。

補足:
Aは入力候補の集合である。部分関数の定義域dom(f)を値が定まる入力の集合と呼ぶ流儀では、R3の定義域は{0}である。全域関数は、入力候補のすべてで値が定まる部分関数である。

用語:
- 全域関数 = total function /ˈtoʊtəl ˈfʌŋkʃən/
- 部分関数 = partial function /ˈpɑrʃəl ˈfʌŋkʃən/
- 未定義 = undefined /ˌʌndɪˈfaɪnd/

参考:
- Open Logic Project, Partial Functions. https://builds.openlogicproject.org/content/sets-functions-relations/functions/partial-functions.pdf
-->

---

# <span class="slide-kind exercise">演習 1.1-2</span>部分関数を全域関数にする

<div class="split wide-target">
<div>

<figure class="mapping-card" role="img" aria-label="R。入力は0、1、2。出力の候補は0、1、2。0から1、2から0への矢印。">
<figcaption>

$R$

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y20">0</span>
<span class="mapping-node mapping-in mapping-y62">1</span>
<span class="mapping-node mapping-in mapping-y104">2</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y20 mapping-angle-23p6"></span>
<span class="mapping-arrow mapping-y104 mapping-angle-m41p2"></span>
</div>
</figure>

<aside class="ref-box">
<h2 class="ref-title">判定に使う条件</h2>

全域関数では各入力から矢印がちょうど1本出る。

</aside>

</div>
<div>

1. 値が未定義の入力を挙げよ。矢印を保ち、入力候補だけを変えて全域関数にせよ。
2. 入力候補を保ち、$(1,2)$と$(0,2)$を別々に書き足せ。どちらで全域関数になるか。

</div>
</div>

<!--
進行:
出発する矢印がない入力に注目させる。第1問は入力候補を変え、第2問は入力候補を固定して矢印を加える。
-->

---

# <span class="slide-kind answer">解答 1.1-2</span>部分関数を全域関数にする

<div class="mapping-row">

<figure class="mapping-card" role="img" aria-label="制限後の入力。入力は0、2。出力の候補は0、1、2。0から1、2から0への矢印。">
<figcaption>

入力を$\{0,2\}$に限る

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y41">0</span>
<span class="mapping-node mapping-in mapping-y83">2</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y41 mapping-angle-12p3"></span>
<span class="mapping-arrow mapping-y83 mapping-angle-m33p3"></span>
</div>
</figure>

<figure class="mapping-card" role="img" aria-label="全域関数になる例。入力は0、1、2。出力の候補は0、1、2。0から1、2から0、1から2への矢印。">
<figcaption>

$(1,2)$を加える

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y20">0</span>
<span class="mapping-node mapping-in mapping-y62">1</span>
<span class="mapping-node mapping-in mapping-y104">2</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y20 mapping-angle-23p6"></span>
<span class="mapping-arrow mapping-y104 mapping-angle-m41p2"></span>
<span class="mapping-arrow mapping-added mapping-y62 mapping-angle-23p6"></span>
</div>
</figure>

<figure class="mapping-card" role="img" aria-label="一意性に反する例。入力は0、1、2。出力の候補は0、1、2。0から1、2から0、0から2への矢印。">
<figcaption>

$(0,2)$を加える

</figcaption>
<div class="mapping-head" aria-hidden="true"><span>入力</span><span>出力</span></div>
<div class="mapping-stage" aria-hidden="true">
<span class="mapping-node mapping-in mapping-y20">0</span>
<span class="mapping-node mapping-in mapping-y62">1</span>
<span class="mapping-node mapping-in mapping-y104">2</span>
<span class="mapping-node mapping-out mapping-y20">0</span>
<span class="mapping-node mapping-out mapping-y62">1</span>
<span class="mapping-node mapping-out mapping-y104">2</span>
<span class="mapping-arrow mapping-y20 mapping-angle-23p6"></span>
<span class="mapping-arrow mapping-y104 mapping-angle-m41p2"></span>
<span class="mapping-arrow mapping-added mapping-y20 mapping-angle-41p2"></span>
</div>
</figure>

</div>

1. 左の図では、出力が未定義の$1$を入力候補から外した。
2. 中央の図は$1$の出力を補い、各入力から1本ずつ出る。右の図は$0$から2本出て、$1$からは0本のままである。

<!--
補足:
黄色で示した矢印が、第2問で加えた対応である。第2問では(1,0)や(1,1)を加えても全域関数になる。すでに値が定まっている入力への対応を保ちながら、未定義の入力に出力を補うことが要点である。
-->

---

# <span class="slide-kind">講義</span>対応と計算手順

同じ関数の値を、異なる手順で求められる。たとえば次の二つは、どちらも$7$の二倍を求める。
$$
2\times 7 = 14,\qquad 7+7=14
$$
関数のグラフが表すのは各入力に対応する出力である。計算を扱うには、出力に至る操作も記述したい。

式を書き換えて計算するとき、どの入力にも出力があるか。書き換える順番が違っても、得られる結果は同じか。

<!--
用語:
- 関数のグラフ = graph of a function /ɡræf əv ə ˈfʌŋkʃən/
-->

---

<!-- header: "第1回 › 1. 関数と計算 › 1.2 式の書き換えとしての計算" -->


# <span class="slide-kind">講義</span>式の書き換えとしての計算

次の式では、括弧内の加算を先に済ませ、その結果を使って乗算している。
$$
(2+3)\times4 \longrightarrow 5\times4 \longrightarrow 20
$$
この講義では、**有限の項を規則に従って書き換える**という計算モデルを扱う。

<!--
進行:
「最初の矢印で式のどこが変わったか」と問う。加算を済ませた部分を示し、残りの部分が変わっていないことを確認する。β簡約でも同様に、書き換えた部分を確認する。

用語:
- 項 = term /tɝm/
- 書き換え = rewriting /ˌriˈraɪtɪŋ/
- 項の書き換え = term rewriting /tɝm ˌriˈraɪtɪŋ/
-->

---

# <span class="slide-kind">講義</span>計算モデルとチャーチ・チューリングの提唱

**計算モデル**は、計算の手順を明確な規則で記述する枠組みである。λ計算は式を書き換え、チューリングマシンはテープ上の記号を読み書きする。

λ計算とチューリングマシンで計算できる関数の範囲は等しい。これは数学の定理である。

**チャーチ・チューリングの提唱**は、この範囲が「手順に従って機械的に計算できる関数」の範囲と一致するという主張である。

まずλ計算の規則を使い、第2回でSKIとイオタによる表し方を扱う。

<!--
進行:
第2回のλ項からSKIへの変換と、第4回末の「計算とは何か」で計算モデルの話に戻る。

補足:
チューリングマシンは、マス目に区切られた無限に長いテープ、読み書きヘッド、有限個の状態、遷移規則を備えた抽象機械である。各手では、現在の状態と読んだ記号に応じて、書く記号、ヘッドの移動、次の状態を決める。
二つの形式モデルの同値性は証明できる。提唱は、直感的な概念である機械的な計算可能性を、これらの形式モデルで捉えるという主張である。
自然数を入出力とする計算は、第3章のチャーチ数で具体化する。全域性と一意性は第2章末で回収する。

用語:
- 計算モデル = model of computation /ˈmɑdəl əv ˌkɑmpjəˈteɪʃən/
- λ計算 = lambda calculus /ˈlæmdə ˈkælkjələs/
- チューリングマシン = Turing machine /ˈtʊrɪŋ məˈʃin/
- チャーチ・チューリングの提唱 = Church–Turing thesis /tʃɝtʃ ˈtʊrɪŋ ˈθisɪs/

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §1.4. https://arxiv.org/abs/0804.3434
- Stanford Encyclopedia of Philosophy, Turing Machines. https://plato.stanford.edu/entries/turing-machine/
-->

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第2章</p>

# λ計算の規則

- 2.1 構文と束縛
- 2.2 β簡約
- 2.3 α変換
- 2.4 結果の一意性と全域性

---

<!-- header: "第1回 › 2. λ計算の規則 › 2.1 構文と束縛" -->


# <span class="slide-kind">講義</span>λ項の構文

| 形式 | 名称 | 意味 |
|---|---|---|
| $x$ | 変数 | 名前$x$ |
| $\lambda x.\,M$ | 抽象 | $x$を引数とする。$M$が本体 |
| $M\,N$ | 適用 | $M$を$N$に適用する |

これらを有限回組み合わせて項を作る。

無型λ計算では、任意の二つの項から適用$M\,N$を作れる。数を計算するときは、どの項を入力や出力として読むかを別に定める。

<!--
補足:
変数は、項の中で単独で使える名前である。`(λ x. M) N`では、抽象が宣言するxが仮引数、適用で渡すNが実引数である。Nには変数・抽象・適用のどれも使える。

用語:
- λ項 = lambda term /ˈlæmdə tɝm/
- 変数 = variable /ˈvɛriəbəl/
- 抽象 = abstraction /æbˈstrækʃən/ (lambda abstraction /ˈlæmdə æbˈstrækʃən/)
- 本体 = body /ˈbɑdi/
- 適用 = application /ˌæpləˈkeɪʃən/ (apply /əˈplaɪ/)
-->

---

# <span class="slide-kind">講義</span>括弧の省略

**適用は左結合**
$$
M\,N\,L \equiv (M\,N)\,L
$$
**抽象の本体は右端まで**
$$
\begin{aligned}
\lambda x.\,M\,N &\equiv \lambda x.\,(M\,N) \\
\lambda x.\lambda y.\,M &\equiv \lambda x.\,(\lambda y.\,M)
\end{aligned}
$$
ここで$\equiv$は、括弧を補うと同じ構造になることを表す。

<!--
補足:
演算や適用が続くとき、結合の規則は括弧を補う向きを定める。引き算やλ計算の適用は左結合で、たとえば`a − b − c`は`(a − b) − c`と読む。Leanの関数型の矢印は右結合なので、4.1の`ChurchNat → ChurchNat → ChurchNat`は`ChurchNat → (ChurchNat → ChurchNat)`と読む。

用語:
- 左結合 = left associativity /lɛft əˌsoʊʃiəˈtɪvəti/ (left-associative /lɛft əˈsoʊʃiətɪv/)
-->

---

# <span class="slide-kind">講義</span>変数の束縛と代入

変数の出現は、それを囲む同じ名前のλのうち、最も内側のものに束縛される。該当するλがなければ、その出現は自由である。
$$
\lambda x.\,x\,y
$$
本体の$x$はこのλに**束縛**され、$y$は**自由**である。$M[x\mathrel{:=}N]$は、$M$内で自由に現れる$x$を$N$で置き換える。

<!--
補足:
変数が束縛されるか自由かは、同じ名前でも出現ごとに決まる。`(λ x. x) x`では、最初のxが束縛を導入し、本体のxが束縛される。末尾の実引数のxは抽象の外にあり、自由である。

用語:
- 変数の束縛 = variable binding /ˈvɛriəbəl ˈbaɪndɪŋ/ (bind /baɪnd/)
- 束縛変数 = bound variable /baʊnd ˈvɛriəbəl/
- 束縛変数名 = name of a bound variable /neɪm əv ə baʊnd ˈvɛriəbəl/
- 自由 = free /fri/
- 自由変数 = free variable /fri ˈvɛriəbəl/
- 代入 = substitution /ˌsʌbstəˈtuʃən/ (substitute /ˈsʌbstətut/)
-->

---

<!-- header: "第1回 › 2. λ計算の規則 › 2.2 β簡約" -->


# <span class="slide-kind">講義</span>β簡約の規則

適用$(\lambda x.\,M)\,N$では、本体$M$に自由に現れる$x$を引数$N$で置き換える。
$$
(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]
$$
λの本体や適用の引数など、式の一部分にもこの規則を使える。

代入によって$N$の自由変数が束縛される場合は、先に$M$内の束縛変数名を変える。具体例は後の演習で扱う。

<!--
用語:
- β簡約 = β-reduction /ˈbeɪtə rɪˈdʌkʃən/ (reduce /rɪˈdus/)
- β簡約箇所 = β-redex /ˈbeɪtə ˈridɛks/ (reducible expression /rɪˈdusəbəl ɪkˈsprɛʃən/)
- 変数捕獲 = variable capture /ˈvɛriəbəl ˈkæptʃɚ/ (capture /ˈkæptʃɚ/)
- 捕獲回避代入 = capture-avoiding substitution /ˈkæptʃɚ əˈvɔɪdɪŋ ˌsʌbstəˈtuʃən/
-->

---

# <span class="slide-kind exercise">演習 2.2-1</span>引数を使う場合と捨てる場合

<div class="split">
<div>
<div class="target-expr">

$(\lambda x.\,x)\,a$  
$(\lambda x.\,y)\,a$

</div>

それぞれβ簡約を一手行え。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]$

適用は左結合。本体では自由な出現だけを置き換える。

</aside>
</div>

<!--
進行:
各問で引数と抽象の本体を先に指してもらう。第2問で引数を代入しようとする受講者には、本体に置換対象となる変数の出現があるかを尋ねる。
-->

---

# <span class="slide-kind answer">解答 2.2-1</span>引数を使う場合と捨てる場合


$$
(\lambda x.\,x)\,a \xrightarrow{\beta} a
$$
本体の$x$を$a$に置き換える。
$$
(\lambda x.\,y)\,a \xrightarrow{\beta} y
$$
本体に$x$が現れないので、引数$a$を捨てる。

---

# <span class="slide-kind exercise">演習 2.2-2</span>2引数の順次適用

<div class="split">
<div>
<div class="target-expr">

$(\lambda x.\lambda y.\,x)\,a\,b$  
$(\lambda x.\lambda y.\,y)\,a\,b$

</div>

左結合を確認し、それぞれ一手ずつ簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]$

適用は左結合。本体では自由な出現だけを置き換える。

</aside>
</div>

<!--
進行:
ヒントは括弧をすべて書くこと。最初の一手だけで止めて、残った式がもう一つの引数を受け取れる理由を確認してから次へ進む。
-->

---

# <span class="slide-kind answer">解答 2.2-2</span>2引数の順次適用（1）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$((\lambda x.\lambda y.\,x)\,a)\,b$

<span class="note">左結合で読む</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda y.\,a)\,b$</mark>

<span class="note">第1引数を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$a$</mark>

<span class="note">第2引数を捨てる</span>

</div>
</div>

最初の適用の結果も抽象なので、第2引数を渡せる。

---

# <span class="slide-kind answer">解答 2.2-2</span>2引数の順次適用（2）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$((\lambda x.\lambda y.\,y)\,a)\,b$

<span class="note">左結合で読む</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda y.\,y)\,b$

<span class="note">第1引数を捨てる</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$b$</mark>

<span class="note">第2引数を返す</span>

</div>
</div>

複数の引数をまとめて取る関数を、このように引数を一つずつ受け取る形に変換することを**カリー化**という。

<!--
補足:
`A × B → C`の関数は、aとbを組にして一つの引数`(a,b)`として受け取る。カリー化すると`A → (B → C)`になり、aを受け取った時点で、bを待つ関数を返す。たとえば、`f(a,b)`に対応するカリー化後の適用は`(g a) b`と書ける。

用語:
- カリー化 = currying /ˈkɝiɪŋ/ (curry /ˈkɝi/)
-->

---

# <span class="slide-kind exercise">演習 2.2-3</span>高階関数の適用

<div class="split wide-target">
<div>
<div class="target-expr">

$(\lambda f.\,f\,a)\,(\lambda x.\,x)$  
$(\lambda f.\lambda x.\,f\,(f\,x))\,g\,a$

</div>

それぞれβ簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]$

適用は左結合。本体では自由な出現だけを置き換える。

</aside>
</div>

<!--
進行:
第1問では、引数の抽象全体を括弧ごと代入してもらう。第2問では、最終式を書く前に、本体で変数fが何回現れるかを数えてもらう。
-->

---

# <span class="slide-kind answer">解答 2.2-3</span>高階関数の適用（1）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$(\lambda f.\,f\,a)\,(\lambda x.\,x)$

<span class="note">元の式</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda x.\,x)\,a$</mark>

<span class="note">引数の抽象を本体に代入する</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$a$</mark>

<span class="note">恒等関数を適用</span>

</div>
</div>

<!--
補足:
高階関数とは、関数を引数に取るか、関数を返す関数である。この問題の`λ f. f a`は、関数fを受け取り、それをaに適用する。

用語:
- 高階関数 = higher-order function /ˈhaɪɚ ˈɔrdɚ ˈfʌŋkʃən/
- 恒等関数 = identity function /aɪˈdɛntəti ˈfʌŋkʃən/
-->

---

# <span class="slide-kind answer">解答 2.2-3</span>高階関数の適用（2）

<div class="steps">
<div class="step">

<span class="arrow"></span>

$(\lambda f.\lambda x.\,f\,(f\,x))\,g\,a$

<span class="note">元の式</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda x.\,g\,(g\,x))\,a$</mark>

<span class="note">関数$g$を受け取る</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$g\,(g\,a)$</mark>

<span class="note">初期値$a$から2回適用</span>

</div>
</div>

適用の回数に注目すると、同じ形で自然数を表せる。

---

<!-- header: "第1回 › 2. λ計算の規則 › 2.3 α変換" -->


# <span class="slide-kind">講義</span>束縛変数名の付け替え

束縛変数名と、そのλが束縛する出現を新しい名前に替えてよい。これを**α変換**と呼ぶ。
$$
\lambda x.\,x\,y\equiv_{\alpha}\lambda z.\,z\,y
$$
$\equiv_{\alpha}$は束縛変数名だけが違うことを表す。新しい名前には、衝突を避けるため式に現れていない名前を選べる。

<!--
用語:
- α変換 = α-conversion /ˈælfə kənˈvɝʒən/ (α-renaming /ˈælfə ˌriˈneɪmɪŋ/)
- α同値 = α-equivalence /ˈælfə ɪˈkwɪvələns/
-->

---

# <span class="slide-kind exercise">演習 2.3</span>変数捕獲の回避

<div class="split">
<div>
<div class="target-expr">

$(\lambda x.\lambda y.\,x)\,y$

</div>

引数の$y$が自由なままになるように簡約せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]$

代入前に、捕獲の原因になる束縛変数名を新しい名前に替える。

</aside>
</div>

<!--
進行:
最初に、末尾のyが自由変数かどうかを尋ねる。簡約後も、代入したyが自由変数であることを確かめる。

補足:
α変換では、変数捕獲を避けられる別の新しい束縛変数名を選んでもよい。
-->

---

# <span class="slide-kind answer">解答 2.3</span>変数捕獲の回避

<div class="steps">
<div class="step">

<span class="arrow"></span>

$(\lambda x.\lambda y.\,x)\,y$

<span class="note">引数の$y$は自由</span>

</div>
<div class="step key">

<span class="arrow">$\equiv_{\alpha}$</span>

<mark class="redex">$(\lambda x.\lambda z.\,x)\,y$</mark>

<span class="note">内側の束縛変数名を$z$に替える</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\lambda z.\,y$</mark>

<span class="note">自由な$y$を代入</span>

</div>
</div>

---

<!-- header: "第1回 › 2. λ計算の規則 › 2.4 結果の一意性と全域性" -->

# <span class="slide-kind">講義</span>簡約の順序と結果の一意性

β簡約できる箇所が残っていない項を**β正規形**と呼ぶ。たとえば、次の項は内側からも外側からも簡約できる。

$$
\begin{aligned}
(\lambda x.\,x)((\lambda y.\,y)a)
  &\xrightarrow{\beta}(\lambda x.\,x)a\xrightarrow{\beta}a &&\text{内側から}\\
(\lambda x.\,x)((\lambda y.\,y)a)
  &\xrightarrow{\beta}(\lambda y.\,y)a\xrightarrow{\beta}a &&\text{外側から}
\end{aligned}
$$

チャーチ・ロッサーの定理により、同じ項からβ正規形が得られるなら、束縛変数名の違い（α同値）を除いて**一意**である。

<!--
進行:
最初の一手で書き換えた箇所をそれぞれ指し、両方ともaに到達したことを確認する。この例は定理の例示であり、一般の場合はチャーチ・ロッサーの定理を使う。

補足:
合流性により、同じ項から得られた二つの項には共通の簡約先がある。両方がすでにβ正規形なら、どちらもそれ以上β簡約できないため、α同値である。

用語:
- β正規形 = beta normal form /ˈbeɪtə ˈnɔrməl fɔrm/
- 合流性 = confluence /ˈkɑnfluəns/

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §4.2. https://arxiv.org/pdf/0804.3434#page=29
-->

---

# <span class="slide-kind">講義</span>停止と全域性

選んだ手順で有限回のうちにβ正規形に達するとき、その簡約は**停止する**。次の$\Omega$は一手進めても元に戻る。

$$
\Omega \mathrel{:=} (\lambda x.\,x\,x)(\lambda x.\,x\,x)
\xrightarrow{\beta}(\lambda x.\,x\,x)(\lambda x.\,x\,x)
$$

$\Omega$自体にはβ正規形がない。$(\lambda z.\,a)\,\Omega$は外側を先に簡約すれば$a$になるが、内側の$\Omega$を選び続けると停止しない。

β正規形を出力とすると、どの簡約順でも正規形に達しない入力では値が**未定義**になる。第1章の**部分関数**と同じく、出力は高々一つである。入力候補のすべてで値が定まれば**全域関数**を表す。

<!--
補足:
$(\lambda z.\,\Omega)\,N$は、どの入力$N$でもβ正規形が得られない。このように値が未定義になる入力を許すと、部分関数になる。第4回では、正規順序と値呼びを比較する。正規順序ならβ正規形があるときに到達する。
次章では、入力も出力もチャーチ数に限る。型付き編では、適用してよい引数を型によって定め、単純型付きλ計算で型が付く項の強正規化性を扱う。
-->

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第3章</p>

# チャーチ数と演算

- 3.1 チャーチ数
- 3.2 加算
- 3.3 乗算

---

<!-- header: "第1回 › 3. チャーチ数と演算 › 3.1 チャーチ数" -->


# <span class="slide-kind">講義</span>チャーチ数

数を、関数$f$を初期値$x$に何回適用するかで表す。$\overline{n}$は自然数$n$のチャーチ数である。

$\overline{0} \mathrel{:=} \lambda f.\lambda x.\,x$  
$\overline{1} \mathrel{:=} \lambda f.\lambda x.\,f\,x$  
$\overline{2} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,x)$  
$\overline{3} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,(f\,x))$

$\equiv_{\mathrm{def}}$は、定義を使って式を書き換えたことを表す。

<!--
用語:
- チャーチ数 = Church numeral /tʃɝtʃ ˈnumərəl/
-->

---

# <span class="slide-kind exercise">演習 3.1</span>チャーチ数の展開と読み取り

<div class="split">
<div>
<div class="target-expr">

$\overline{2}\,g\,a$

</div>

簡約して、$g$が何回現れるか確認せよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義と規則</h2>

$\overline{2} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,x)$

$(\lambda x.\,M)\,N \xrightarrow{\beta} M[x \mathrel{:=} N]$

</aside>
</div>

<!--
進行:
gに具体的な定義を与えずに簡約する。`g(g(a))`が得られたら、次のスライドへ進む前に、gが1を加える関数でaが0の場合の結果を口頭で答えてもらう。
-->

---

# <span class="slide-kind answer">解答 3.1</span>チャーチ数の展開と読み取り

<div class="steps">
<div class="step">

<span class="arrow"></span>

$\overline{2}\,g\,a$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\lambda x.\,f\,(f\,x))\,g\,a$

<span class="note">定義を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$(\lambda x.\,g\,(g\,x))\,a$</mark>

<span class="note">関数を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$g\,(g\,a)$</mark>

<span class="note">初期値を代入</span>

</div>
</div>

$g(t)\mathrel{:=}t+1$、$a\mathrel{:=}0$とすると、$g\,(g\,a)$の値は2になる。

---

<!-- header: "第1回 › 3. チャーチ数と演算 › 3.2 加算" -->


# <span class="slide-kind">講義</span>加算

二つのチャーチ数を順に使って、適用回数を足す。
$$
\mathrm{ADD} \mathrel{:=} \lambda m.\lambda n.\lambda f.\lambda x.\,m\,f\,(n\,f\,x)
$$
$n\,f\,x$で$n$回、そこから$m\,f$でさらに$m$回適用する。

<!--
用語:
- 加算 = addition /əˈdɪʃən/ (add /æd/)
-->

---

# <span class="slide-kind">講義</span>加算の入力と出力

第1章の対応に戻る。定義域は$\mathbb N\times\mathbb N$、終域は$\mathbb N$である。自然数の入力と出力を、λ計算ではチャーチ数で表す。

$$
(\,m,n\,)\longmapsto m+n,\qquad
\mathrm{ADD}\,\overline m\,\overline n
\xrightarrow{\beta\,*}\overline{m+n}
$$

$\beta{*}$の矢印は、0回以上のβ簡約を表す。

どの自然数の組でも$n$回に$m$回が加わり、和のチャーチ数が得られるので**全域**である。同じ入力なら、β正規形から読み取る自然数は**一意**である。

<!--
補足:
乗算も、任意の二つのチャーチ数から積のチャーチ数を得られる。数の計算では、出力のβ正規形がチャーチ数であれば自然数として読み取れる。
-->

---

# <span class="slide-kind exercise">演習 3.2</span>加算　$1+2$

<div class="split">
<div>
<div class="target-expr">

$\mathrm{ADD}\,\overline{1}\,\overline{2}$

</div>

定義を展開し、結果がどのチャーチ数になるか求めよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\begin{aligned}\mathrm{ADD}&\mathrel{:=}\lambda m.\lambda n.\\ &\quad\lambda f.\lambda x.\,m\,f\,(n\,f\,x)\end{aligned}$

$\overline{1} \mathrel{:=} \lambda f.\lambda x.\,f\,x$  
$\overline{2} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,x)$

</aside>
</div>

<!--
進行:
最初の1分は、二つの数を渡した直後の式まで書いてもらう。行き詰まったら、どの式が外側のチャーチ数1の初期値になるかを指す。
-->

---

# <span class="slide-kind answer">解答 3.2</span>加算　$1+2$（1）　引数の代入

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{ADD}\,\overline{1}\,\overline{2}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda m.\lambda n.\lambda f.\lambda x.\,m\,f\,(n\,f\,x))\,\overline{1}\,\overline{2}$

<span class="note">加算を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda n.\lambda f.\lambda x.\,\overline{1}\,f\,(n\,f\,x))\,\overline{2}$

<span class="note">第1引数を代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,\overline{1}\,f\,(\overline{2}\,f\,x)$</mark>

<span class="note">第2引数を代入</span>

</div>
</div>

次に、λの本体にある適用を簡約する。

---

# <span class="slide-kind answer">解答 3.2</span>加算　$1+2$（2）　内側の2回

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\lambda f.\lambda x.\,\overline{1}\,f\,(\overline{2}\,f\,x)$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\lambda f.\lambda x.\,\overline{1}\,f\,((\lambda g.\lambda y.\,g\,(g\,y))\,f\,x)$

<span class="note">内側のチャーチ数2を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,\overline{1}\,f\,((\lambda y.\,f\,(f\,y))\,x)$</mark>

<span class="note">内側で$g$に$f$を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\lambda f.\lambda x.\,\overline{1}\,f\,(f\,(f\,x))$</mark>

<span class="note">内側で$y$に$x$を代入</span>

</div>
</div>

外側のチャーチ数1には、今求めた式が初期値として渡る。

<!--
補足:
チャーチ数2の定義を展開するとき、外側のf、xと区別しやすいように、束縛変数名をg、yにα変換している。この行には定義の展開とα変換をまとめて示している。
-->

---

# <span class="slide-kind answer">解答 3.2</span>加算　$1+2$（3）　外側の1回

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\lambda f.\lambda x.\,\overline{1}\,f\,(f\,(f\,x))$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\lambda f.\lambda x.\,(\lambda g.\lambda y.\,g\,y)\,f\,(f\,(f\,x))$

<span class="note">外側のチャーチ数1を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,(\lambda y.\,f\,y)\,(f\,(f\,x))$</mark>

<span class="note">外側で$g$に$f$を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\lambda f.\lambda x.\,f\,(f\,(f\,x))$

<span class="note">外側で$y$に$f\,(f\,x)$を代入</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="changed">$\overline{3}$</mark>

<span class="note">チャーチ数3の定義</span>

</div>
</div>

---

<!-- header: "第1回 › 3. チャーチ数と演算 › 3.3 乗算" -->


# <span class="slide-kind">講義</span>乗算

1回分の操作を、すでに$n$回繰り返す操作に置き換える。
$$
\mathrm{MUL} \mathrel{:=} \lambda m.\lambda n.\lambda f.\,m\,(n\,f)
$$
$n\,f$をひとまとまりの操作として$m$回使う。

<!--
用語:
- 乗算 = multiplication /ˌmʌltəpləˈkeɪʃən/ (multiply /ˈmʌltəplaɪ/)
-->

---

# <span class="slide-kind exercise">演習 3.3</span>乗算　$2\times3$

<div class="split">
<div>
<div class="target-expr">

$\mathrm{MUL}\,\overline{2}\,\overline{3}$

</div>

関数$f$の適用回数を求めよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$\mathrm{MUL} \mathrel{:=} \lambda m.\lambda n.\lambda f.\,m\,(n\,f)$

$\overline{2} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,x)$  
$\overline{3} \mathrel{:=} \lambda f.\lambda x.\,f\,(f\,(f\,x))$

</aside>
</div>

<!--
進行:
先に、チャーチ数3をfに適用した式を一つの操作として囲ってもらう。展開前に、同じ操作が何回ずつ、何組使われるかを聞く。
-->

---

# <span class="slide-kind answer">解答 3.3</span>乗算　$2\times3$（1）　引数の代入

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{MUL}\,\overline{2}\,\overline{3}$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda m.\lambda n.\lambda f.\,m\,(n\,f))\,\overline{2}\,\overline{3}$

<span class="note">乗算の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$(\lambda n.\lambda f.\,\overline{2}\,(n\,f))\,\overline{3}$

<span class="note">第1引数を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\lambda f.\,\overline{2}\,(\overline{3}\,f)$</mark>

<span class="note">第2引数を代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.3</span>乗算　$2\times3$（2）　3回分の操作の複製

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\lambda f.\,\overline{2}\,(\overline{3}\,f)$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\lambda f.\,(\lambda g.\lambda x.\,g\,(g\,x))\,(\overline{3}\,f)$

<span class="note">チャーチ数2を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,(\overline{3}\,f)\,((\overline{3}\,f)\,x)$</mark>

<span class="note">二つの$g$に$(\overline{3}\,f)$を代入</span>

</div>
</div>

まず内側の適用を簡約する。

---

# <span class="slide-kind answer">解答 3.3</span>乗算　$2\times3$（3）　内側の3回

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\lambda f.\lambda x.\,(\overline{3}\,f)\,((\overline{3}\,f)\,x)$

<span class="note">前ページの式</span>

</div>
<div class="step long-formula">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\lambda f.\lambda x.\,(\overline{3}\,f)\,((\lambda g.\lambda y.\,g\,(g\,(g\,y)))\,f\,x)$

<span class="note">内側のチャーチ数3を展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,(\overline{3}\,f)\,((\lambda y.\,f\,(f\,(f\,y)))\,x)$</mark>

<span class="note">内側で$g$に$f$を代入</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$\lambda f.\lambda x.\,(\overline{3}\,f)\,(f\,(f\,(f\,x)))$</mark>

<span class="note">内側で$y$に$x$を代入</span>

</div>
</div>

---

# <span class="slide-kind answer">解答 3.3</span>乗算　$2\times3$（4）　外側の3回

<div class="steps compact wide">
<div class="step">

<span class="arrow"></span>

$\lambda f.\lambda x.\,(\overline{3}\,f)\,(f\,(f\,(f\,x)))$

<span class="note">前ページの式</span>

</div>
<div class="step long-formula">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$\lambda f.\lambda x.\,((\lambda g.\lambda y.\,g\,(g\,(g\,y)))\,f)\,(f\,(f\,(f\,x)))$

<span class="note">外側のチャーチ数3を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$\lambda f.\lambda x.\,(\lambda y.\,f\,(f\,(f\,y)))\,(f\,(f\,(f\,x)))$

<span class="note">外側で$g$に$f$を代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$\lambda f.\lambda x.\,f\,(f\,(f\,(f\,(f\,(f\,x)))))$</mark>

<span class="note">外側で$y$に内側の結果を代入</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

<mark class="changed">$\overline{6}$</mark>

<span class="note">チャーチ数6の定義</span>

</div>
</div>

---

# <span class="slide-kind">講義</span>チャーチ数の実行と表示

自然数として読むなら、操作に$x\mapsto x+1$、初期値に$0$を渡す。

$f$の適用の入れ子を表示するには、文字列を`f(...)`で囲む操作と、初期値`x`を渡す。

```text
node lecture-demo.mjs
ADD 1 2: 3 f(f(f(x)))
MUL 2 3: 6 f(f(f(f(f(f(x))))))
```

<!--
実演:
`untyped/`で`node lecture-demo.mjs`を実行する。整数表示とfの入れ子を比べ、チャーチ数に渡した操作と初期値が異なることを確認する。後半のイオタの出力は第2回で扱う。
-->

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第4章</p>

# Leanでの検算

- 4.1 入力方法と部分適用
- 4.2 加算と乗算
- 4.3 分配法則

---

<!-- header: "第1回 › 4. Leanでの検算 › 4.1 入力方法と部分適用" -->


# <span class="slide-kind">Lean 導入</span>Leanの入力方法

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Funtyped%2Flecture-01-church-nat.lean)。
左の`#eval toNat two`にカーソルを置く。右のInfoviewに`2`が出る。

<div class="split">
<div>

`\lam`を半角で入力し、スペースキーを押すと`λ`になる。他の記号も同じ手順で入力する。

λ式ではピリオドの後に半角スペースを入れる。<br>
`λ f. λ x. f (f x)`

</div>
<div class="lean-input-table">

| 入力 | 変換後 |
|---|---|
| `\lam` | `λ` |
| `\alpha` | `α` |
| `\to` | `→` |
| `\forall` | `∀` |

</div>
</div>

---

# <span class="slide-kind">Lean 導入</span>加算の部分適用

$$
\mathrm{ADD} \mathrel{:=} \lambda m.\lambda n.\lambda f.\lambda x.\, m\,f\,(n\,f\,x)
$$

Leanの定義では、講義のλ項をそのまま右辺に置き、引数と結果の型を宣言に書く。

```lean
def add : ChurchNat → ChurchNat → ChurchNat :=
  λ m. λ n. λ f. λ x. m f (n f x)
```

`add one`は、カリー化した加算に最初の引数を渡した**部分適用**である。チャーチ数をもう一つ渡すと、その数に1を加えたチャーチ数が返る。

<!--
用語:
- 部分適用 = partial application /ˈpɑrʃəl ˌæpləˈkeɪʃən/
-->

---

<!-- header: "第1回 › 4. Leanでの検算 › 4.2 加算と乗算" -->


# <span class="slide-kind exercise">Lean 演習 4.2</span>チャーチ数の加算と乗算

手計算した$1+2$と$2\times3$を確かめる。各コマンドを`end Lecture01`の直前に入力せよ。

```lean
#check add one
#eval toNat (add one two)
#reduce add one two
#eval toNat (mul two three)
#reduce mul two three
```

`add one`はどんな型か。加算と乗算で、それぞれ数値と`f`の適用回数を照合せよ。

---

# <span class="slide-kind answer">Lean 解答 4.2</span>チャーチ数の加算と乗算

`#check add one`が表示する型は`ChurchNat → ChurchNat`である。

`#eval`の結果は順に`3`と`6`である。`#reduce`は次の項を表示する。

```lean
fun f x => f (f (f x))
fun f x => f (f (f (f (f (f x)))))
```

`fun f x =>`は`λ f. λ x.`に対応する。手計算と同じく、`f`の適用は3回と6回である。

---

<!-- header: "第1回 › 4. Leanでの検算 › 4.3 分配法則" -->


# <span class="slide-kind exercise">Lean 演習 4.3</span>分配法則の検算

次の二つの式をチャーチ数の式に書き換え、`#eval toNat (...)`で結果を比べよ。

$$
(4+7)\times(2+3)
$$

$$
4\times(2+3)+7\times(2+3)
$$

`fromNat 4`と`fromNat 7`で4と7のチャーチ数を作れる。どちらの式でも、括弧で括った部分を先にチャーチ数の式に置き換える。

---

# <span class="slide-kind answer">Lean 解答 4.3</span>分配法則の検算

共通する$2+3$に`b`という名前を付ける。

```lean
def b : ChurchNat := add two three

#eval toNat (mul (add (fromNat 4) (fromNat 7)) b)
#eval toNat (add (mul (fromNat 4) b) (mul (fromNat 7) b))
```

どちらも`55`と表示される。一つ目は$11\times5$、二つ目は$20+35$になる。

---

<!-- header: "第1回 › まとめ" -->

# <span class="slide-kind">講義</span>第1回のまとめ

1. **関数と計算**　入力と出力の対応を関数として定め、式の書き換えで計算を記述した。
2. **λ計算の規則**　β簡約とα変換を使い、正規形の一意性と出力の有無を区別した。
3. **チャーチ数と演算**　適用回数で加算・乗算を表した。自然数の組を入力とすると、どの組にも結果が一つに決まる。
4. **Leanでの検算**　加算・乗算と分配法則の例を検算した。

次回は、変数名の管理を避けながら同じ計算を表す方法を調べる。

<!--
参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §§1–3. https://arxiv.org/abs/0804.3434
-->
