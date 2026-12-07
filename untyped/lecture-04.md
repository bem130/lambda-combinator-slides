---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
lang: ja
title: 第4回　評価戦略と再帰
description: 同じ式でも、簡約する順序によって結果に辿り着けるかが変わる。
url: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-04.html
image: https://bem130.github.io/lambda-combinator-slides/untyped/lecture-04-ogp.png
---

<!-- _class: cover lecture-cover -->
<!-- _paginate: false -->

# どの順番で計算するか

第4回　評価戦略と再帰

同じ式でも、簡約する順序によって結果に辿り着けるかが変わる。

<!--
進行:
ここまでのβ簡約では、各手で簡約箇所を選んできたことを振り返る。この回では評価戦略を定め、同じ項でも簡約の進み方や停止性がどう変わるかを確かめる。
-->

---

# <span class="slide-kind">講義</span>第3回の復習　分岐と繰り返し

- **チャーチブール**は、ifの二つの候補から一つを選ぶ。
- **前者関数と0判定**で、数を一つ減らし、0に達したかを調べられる。
- **チャーチリスト**に空の場合の値と要素を処理する関数を渡すと、sumやmapを書ける。

$$
\mathrm{IF}\,(\mathrm{ISZERO}\,\overline{0})\,a\,b
\xrightarrow{\beta *}\mathrm{IF}\,\mathrm{TRUE}\,a\,b
\xrightarrow{\beta *}a
$$

<!--
進行:
0を基底とする再帰では、aが基底の場合の値、bが再帰の場合の式に対応すると説明する。どの候補をいつ評価するかを問い、この回の評価戦略につなげる。
-->

---

<!-- _header: "" -->

# 第4回の見通し

<div class="split">
<div>

## 今回理解したい点

- 正規順序と値呼びで簡約箇所を選び、停止するかを調べる
- YとZを使って再帰の呼び出し先を組み立てる
- 値呼びで再帰と分岐の評価を遅らせる理由を説明する

</div>
<aside class="ref-box">
<h2 class="ref-title">今回の構成</h2>

1. 評価戦略と停止性
2. 不動点コンビネータと再帰
3. 再帰関数の計算
4. Leanでの検算

</aside>
</div>

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第1章</p>

# 評価戦略と停止性

- 1.1 正規順序と値呼び
- 1.2 循環する項Ω

---

<!-- header: "第4回 › 1. 評価戦略と停止性 › 1.1 正規順序と値呼び" -->


# <span class="slide-kind">講義</span>正規順序と値呼び

**正規順序**では、外側を先に調べ、左右の部分項では左から調べて、最初に見つかったβ簡約箇所を選ぶ。必要なら抽象の本体も簡約する。

**値呼び**では、関数側、引数側の順に値にしてから適用する。この回では、閉じた抽象を値とし、抽象の本体は簡約しない。

β簡約できる箇所が残っていないλ項を**正規形**と呼ぶ。

<!--
用語:
- 評価戦略 = evaluation strategy /ɪˌvæljuˈeɪʃən ˈstrætədʒi/
- 簡約順序 = order of reduction /ˈɔrdɚ əv rɪˈdʌkʃən/
- 正規順序 = normal order /ˈnɔrməl ˈɔrdɚ/ (leftmost-outermost reduction /ˈlɛftmoʊst ˈaʊtɚmoʊst rɪˈdʌkʃən/)
- 値呼び = call by value /kɔl baɪ ˈvælju/ (CBV /ˌsi ˌbi ˈvi/)
- 値 = value /ˈvælju/
- 正規形 = normal form /ˈnɔrməl fɔrm/
-->

---

<!-- header: "第4回 › 1. 評価戦略と停止性 › 1.2 循環する項Ω" -->


# <span class="slide-kind">講義</span>循環する項$\Omega$


$$
\Omega \mathrel{:=} (\lambda x.\,x\,x)\,(\lambda x.\,x\,x)
$$
左の抽象の本体$x\,x$に右の抽象を代入すると、出発点と同じ形に戻る。
$$
(\lambda x.\,x\,x)\,(\lambda x.\,x\,x)\xrightarrow{\beta}(\lambda x.\,x\,x)\,(\lambda x.\,x\,x)
$$

<!--
用語:
- 停止性 = termination /ˌtɝməˈneɪʃən/
- 発散 = divergence /dɪˈvɝdʒəns/ (diverge /dɪˈvɝdʒ/)
- 発散する項 = diverging term /dɪˈvɝdʒɪŋ tɝm/
-->


---

# <span class="slide-kind exercise">演習 1.2</span>捨てる引数の評価順序

<div class="split">
<div>
<div class="target-expr">

$(\lambda x.\,\lambda u.\,u)\,\Omega$

</div>

正規順序と値呼びで、最初にどの部分を簡約するか答えよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$\Omega \xrightarrow{\beta} \Omega$

正規順序は外側から選ぶ。値呼びは引数を値にしてから適用する。

</aside>
</div>

<!--
進行:
最初の一手だけを書かせる。正規順序では式全体、値呼びでは右の引数を囲む。答え合わせでは、式が戻った後も同じ箇所が選ばれる理由を聞く。
-->

---

# <span class="slide-kind answer">解答 1.2</span>捨てる引数の評価順序


$$
(\lambda x.\lambda u.\,u)\,\Omega \xrightarrow{\beta} \lambda u.\,u
$$
**正規順序**では、$\Omega$を捨て、1手で$\lambda u.\,u$に達して停止する。

**値呼び**では、$\Omega$の簡約で同じ項に戻り続けるため、停止しない。

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第2章</p>

# 不動点コンビネータと再帰

- 2.1 正規順序とY
- 2.2 値呼びとZ
- 2.3 分岐の遅延

---

<!-- header: "第4回 › 2. 不動点コンビネータと再帰 › 2.1 正規順序とY" -->


# <span class="slide-kind">講義</span>再帰と不動点

再帰する関数の本体を作るとき、呼び出し先を引数として受け取る。たとえば$F$に再帰呼び出し先$r$を渡せば、$F\,r$が階乗の一段分を表す。

求めるのは、再帰呼び出し先に自分自身を使う$G$である。
$$
G = F\,G
$$
この関係を満たす$G$を$F$の不動点と呼ぶ。λ計算では、β簡約を順方向または逆方向に有限回つないで移り合えることを**β同値**といい、$=_{\beta}$と書く。

<!--
用語:
- 再帰 = recursion /rɪˈkɝʒən/
- 再帰呼び出し = recursive call /rɪˈkɝsɪv kɔl/
- 不動点 = fixed point /fɪkst pɔɪnt/ (fixpoint /ˈfɪkspɔɪnt/)
- β同値 = β-equivalence /ˈbeɪtə ɪˈkwɪvələns/ (β-convertibility /ˈbeɪtə kənˌvɝtəˈbɪləti/)
-->

---

# <span class="slide-kind">講義</span>不動点コンビネータ$Y$


$$
Y \mathrel{:=} \lambda f.\,(\lambda x.\,f\,(x\,x))\,(\lambda x.\,f\,(x\,x))
$$
任意の$F$に対し、次の略記を使って自己適用を追う。
$$
W_F \mathrel{:=} \lambda x.\,F\,(x\,x)
$$
束縛変数名$x$は$F$の自由変数の捕獲を避けるように選ぶ。

二つの項が共通の項にβ簡約できれば、二つの項はβ同値である。

<!--
補足:
逆に、β同値な二つの項には共通の簡約先が存在する。これはチャーチ・ロッサーの定理による。

用語:
- 不動点コンビネータ = fixed-point combinator /fɪkst pɔɪnt ˈkɑmbɪˌneɪtɚ/
- Yコンビネータ = Y combinator /waɪ ˈkɑmbɪˌneɪtɚ/
- チャーチ・ロッサーの定理 = Church–Rosser theorem /tʃɝtʃ ˈrɑsɚ ˈθirəm/
- 合流性 = confluence /ˈkɑnfluəns/
-->

---

# <span class="slide-kind exercise">演習 2.1</span>自己適用のβ簡約

<div class="split">
<div>
<div class="target-expr">

$Y\,F$  
$W_F\,W_F$

</div>

それぞれ定義を展開し、β簡約を一手行え。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$Y\mathrel{:=}\lambda f.\,W_f\,W_f$<br>
$W_f\mathrel{:=}\lambda x.\,f\,(x\,x)$

必要なら束縛変数名を付け替える。

</aside>
</div>

<!--
進行:
`W_F W_F`を板書し、左側の`W_F`だけを展開する。本体に現れる二つのxのそれぞれに、右側の`W_F`を代入することを確認する。
-->

---

# <span class="slide-kind answer">解答 2.1</span>自己適用のβ簡約

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$Y\,F$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\,W_f\,W_f)\,F$

<span class="note">略記を使って$Y$の定義を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

$W_F\,W_F$

<span class="note">二つの$f$に$F$を代入</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda x.\,F\,(x\,x))\,W_F$

<span class="note">左側の$W_F$だけを展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$F\,(W_F\,W_F)$</mark>

<span class="note">二つの$x$に$W_F$を代入</span>

</div>
</div>

---

# <span class="slide-kind answer">補足 2.1</span>不動点の式の右辺

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$F\,(Y\,F)$

<span class="note">不動点の式の右辺</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$F\,((\lambda f.\,W_f\,W_f)\,F)$

<span class="note">引数の中だけで$Y$を展開</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="changed">$F\,(W_F\,W_F)$</mark>

<span class="note">引数の中で$f$に$F$を代入</span>

</div>
</div>

$Y\,F$と$F\,(Y\,F)$は同じ項に辿り着く。よって$Y\,F=_{\beta}F\,(Y\,F)$。

<!--
進行:
左辺と右辺を2列に並べ、共通の項に達したところで止める。

補足:
共通の簡約先を示せば、両辺のβ同値が従う。
-->

---

<!-- header: "第4回 › 2. 不動点コンビネータと再帰 › 2.2 値呼びとZ" -->


# <span class="slide-kind">講義</span>値呼びの不動点コンビネータ$Z$

値呼びで$Y\,F$を使うと、$F$の本体に進む前に自己適用を繰り返す。$Z$は自己適用をλの本体に置き、引数が渡されるまで簡約を遅らせる。
$$
Z \mathrel{:=} \lambda f.\,(\lambda x.\,f\,(\lambda v.\,x\,x\,v))\,(\lambda x.\,f\,(\lambda v.\,x\,x\,v))
$$
再帰を遅らせるのは内側の$\lambda v$である。

<!--
用語:
- Zコンビネータ = Z combinator /zi ˈkɑmbɪˌneɪtɚ/
- η展開 = η-expansion /ˈeɪtə ɪkˈspænʃən/
- η展開による遅延 = delaying evaluation via η-expansion /dɪˈleɪɪŋ ɪˌvæljuˈeɪʃən ˈvaɪə ˈeɪtə ɪkˈspænʃən/
-->

---

# <span class="slide-kind exercise">演習 2.2</span>$Z$による再帰関数の受け渡し

<div class="split">
<div>
<div class="target-expr">

$Z\,F$

</div>

値呼びを使う。$F$は閉じた抽象とし、$F$に渡る引数がどんな形か示せ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う定義</h2>

$H_f\mathrel{:=}\lambda x.\,f\,(\lambda v.\,x\,x\,v)$

$Z\mathrel{:=}\lambda f.\,H_f\,H_f$

閉じた抽象は値である。

</aside>
</div>

<!--
進行:
Fに渡す引数が抽象になったところで止める。この時点で自己適用を簡約するか、引数を渡してから簡約するかを尋ね、値呼びの定義を参照する。
-->

---

# <span class="slide-kind answer">解答 2.2</span>$Z$による再帰関数の受け渡し（1）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$Z\,F$

<span class="note">元の式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda f.\,H_f\,H_f)\,F$

<span class="note">内側の二つの抽象を$H_f$と書く</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$H_F\,H_F$</mark>

<span class="note">二つの$f$に$F$を代入</span>

</div>
</div>

$H_f\mathrel{:=}\lambda x.\,f\,(\lambda v.\,x\,x\,v)$と略記した。右の$H_F$は抽象なので、値呼びで適用できる。

---

# <span class="slide-kind answer">解答 2.2</span>$Z$による再帰関数の受け渡し（2）

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$H_F\,H_F$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$\equiv_{\mathrm{def}}$</span>

$(\lambda x.\,F\,(\lambda v.\,x\,x\,v))\,H_F$

<span class="note">左側だけを展開</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta}$</span>

<mark class="redex">$F\,(\lambda v.\,H_F\,H_F\,v)$</mark>

<span class="note">二つの$x$に$H_F$を代入</span>

</div>
</div>

右側の抽象はすでに値である。自己適用は、実際の引数$v$が渡されたときに始まる。

---

<!-- header: "第4回 › 2. 不動点コンビネータと再帰 › 2.3 分岐の遅延" -->


# <span class="slide-kind">講義</span>値呼びでの分岐の遅延

第3回のif式を値呼びで実行するには、二つの候補がともに値になっている必要がある。

計算をそれぞれλの本体に入れ、選ばれた方にだけダミー引数$I$を渡す。
$$
\mathrm{IF}\,b\,(\lambda u.\,M)\,(\lambda u.\,N)\,I
$$
ここで$u$は候補に自由に現れない新しい名前とする。

<!--
進行:
if式に二つの候補をそのまま渡す場合と、サンクとして渡す場合を口頭で比べる。

補足:
ダミー引数を適用することで、選ばれた候補のサンクの本体だけを評価する。

用語:
- サンク = thunk /θʌŋk/（評価を遅らせるための関数）
- ダミー引数 = dummy argument /ˈdʌmi ˈɑrɡjəmənt/
-->

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第3章</p>

# 再帰関数の計算

- 3.1 階乗
- 3.2 フィボナッチ数

---

<!-- header: "第4回 › 3. 再帰関数の計算 › 3.1 階乗" -->


# <span class="slide-kind">講義</span>階乗の再帰式

自然数の階乗は、$0!=1$と$n!=n\cdot(n-1)!\ (n>0)$で定義する。

λ計算では、0なら$\overline{1}$を返す。正なら、前者の階乗を$r$で求め、入力を掛ける。
$$
F_{\mathrm{fac}}\mathrel{:=}\lambda r.\lambda n.\,\mathrm{IF}\,(\mathrm{ISZERO}\,n)\,\overline{1}\,(\mathrm{MUL}\,n\,(r\,(\mathrm{PRED}\,n)))
$$
$\mathrm{FAC}\mathrel{:=}Y\,F_{\mathrm{fac}}$とすると、$\mathrm{FAC}\,\overline{n}$は$\overline{n!}$とβ同値になる。

この後の手計算はβ同値を使い、Lean演習は正規順序を使う。値呼びで実行する場合は、前に示した$Z$と遅延した分岐を使う。

<!--
用語:
- 基底の場合 = base case /beɪs keɪs/
- 再帰の場合 = recursive case /rɪˈkɝsɪv keɪs/
- 階乗 = factorial /fækˈtɔriəl/
-->

---

# <span class="slide-kind exercise">演習 3.1</span>階乗　$3!$

<div class="split">
<div>
<div class="target-expr">

$\mathrm{FAC}\,\overline{3}$

</div>

基底（0）まで展開し、内側から順に値を求めよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う再帰の式</h2>

$\mathrm{FAC}\,\overline{0}=_{\beta}\overline{1}$

$\begin{aligned}\mathrm{FAC}\,\overline{n}\ =_{\beta}{}&\mathrm{MUL}\,\overline{n}\\ &\qquad(\mathrm{FAC}\,\overline{n-1})\end{aligned}$

二つ目の式は正の$n$に使う。

</aside>
</div>

<!--
進行:
まず、入力3から基底の0までの再帰呼び出しを書いてもらう。次に、基底から内側の積を順に求めると説明する。解答を示す前に、階乗が0で返す値を尋ねる。
-->

---

# <span class="slide-kind answer">解答 3.1</span>階乗　$3!$（1）　基底の場合

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{FAC}\,\overline{0}$

<span class="note">入力は0</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

$F_{\mathrm{fac}}\,\mathrm{FAC}\,\overline{0}$

<span class="note">不動点の式で本体を一段開く</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

$\mathrm{IF}\,(\mathrm{ISZERO}\,\overline{0})\,\overline{1}\,Q_0$

<span class="note">本体に呼び出し先と入力を代入</span>

</div>
<div class="step key">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="redex">$\mathrm{IF}\,\mathrm{TRUE}\,\overline{1}\,Q_0$</mark>

<span class="note">0判定で真を得る</span>

</div>
<div class="step">

<span class="arrow">$\xrightarrow{\beta *}$</span>

<mark class="changed">$\overline{1}$</mark>

<span class="note">真が1を選び、再帰側を捨てる</span>

</div>
</div>

$Q_n\mathrel{:=}\mathrm{MUL}\,\overline{n}\,(\mathrm{FAC}\,(\mathrm{PRED}\,\overline{n}))$は再帰する側の候補である。

---

# <span class="slide-kind answer">解答 3.1</span>階乗　$3!$（2）　再帰の展開

<div class="steps compact wide">
<div class="step">

<span class="arrow"></span>

$\mathrm{FAC}\,\overline{3}$

<span class="note">入力は3</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

$\mathrm{MUL}\,\overline{3}\,(\mathrm{FAC}\,\overline{2})$

<span class="note">入力3の展開（前者は2）</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

$\mathrm{MUL}\,\overline{3}\,(\mathrm{MUL}\,\overline{2}\,(\mathrm{FAC}\,\overline{1}))$

<span class="note">入力2の展開（前者は1）</span>

</div>
<div class="step key">

<span class="arrow">$=_{\beta}$</span>

<mark class="redex">$\mathrm{MUL}\,\overline{3}\,(\mathrm{MUL}\,\overline{2}\,(\mathrm{MUL}\,\overline{1}\,(\mathrm{FAC}\,\overline{0})))$</mark>

<span class="note">入力1の展開（前者は0）</span>

</div>
</div>

正の入力では再帰側が選ばれるので、現在の数と一つ前の階乗を掛ける。

---

# <span class="slide-kind answer">解答 3.1</span>階乗　$3!$（3）　内側の積の計算

<div class="steps compact wide">
<div class="step">

<span class="arrow"></span>

$\mathrm{MUL}\,\overline{3}\,(\mathrm{MUL}\,\overline{2}\,(\mathrm{MUL}\,\overline{1}\,(\mathrm{FAC}\,\overline{0})))$

<span class="note">前ページの式</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

$\mathrm{MUL}\,\overline{3}\,(\mathrm{MUL}\,\overline{2}\,(\mathrm{MUL}\,\overline{1}\,\overline{1}))$

<span class="note">0の階乗を1にする</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

$\mathrm{MUL}\,\overline{3}\,(\mathrm{MUL}\,\overline{2}\,\overline{1})$

<span class="note">一番内側で1×1</span>

</div>
<div class="step key">

<span class="arrow">$=_{\beta}$</span>

<mark class="redex">$\mathrm{MUL}\,\overline{3}\,\overline{2}$</mark>

<span class="note">次に2×1</span>

</div>
<div class="step">

<span class="arrow">$=_{\beta}$</span>

<mark class="changed">$\overline{6}$</mark>

<span class="note">最後に3×2</span>

</div>
</div>

---

<!-- header: "第4回 › 3. 再帰関数の計算 › 3.2 フィボナッチ数" -->


# <span class="slide-kind">講義</span>フィボナッチ数の再帰式

通常の再帰式は$F_0=0$、$F_1=1$、$F_n=F_{n-1}+F_{n-2}\ (n\ge 2)$である。

$\mathrm{FIB}\mathrel{:=}Y\,F_{\mathrm{fib}}$、$F_{\mathrm{fib}}\mathrel{:=}\lambda r.\lambda n.\,B$とする。
$$
\begin{aligned} B &\mathrel{:=}\mathrm{IF}\,(\mathrm{ISZERO}\,n)\,\overline{0}\,(\mathrm{IF}\,(\mathrm{ISZERO}\,p)\,\overline{1}\,A) \\ A &\mathrel{:=}\mathrm{ADD}\,(r\,p)\,(r\,(\mathrm{PRED}\,p)),\qquad p\mathrel{:=}\mathrm{PRED}\,n \end{aligned}
$$
0判定は順に$n=0$と$n=1$に対応する。$n\ge 2$の分岐も再帰式に従うので、$\mathrm{FIB}\,\overline{n}$は$\overline{F_n}$とβ同値になる。

<!--
補足:
pはλnの本体に現れるPRED nの略記である。このnはλnに束縛される。Leanの項では、PRED nを補助のλ抽象の実引数として渡す。

用語:
- フィボナッチ数 = Fibonacci number /ˌfɪbəˈnɑtʃi ˈnʌmbɚ/
- 呼び出し木 = call tree /kɔl tri/
-->

---

# <span class="slide-kind exercise">演習 3.2</span>フィボナッチ数　$F_4$

<div class="split">
<div>
<div class="target-expr">

$\mathrm{FIB}\,\overline{4}$

</div>

再帰を展開して$F_4$を求めよ。呼び出しを木にして、同じ入力が何回現れるかも数えよ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う再帰の式</h2>

$F_0=0,\quad F_1=1$  
$F_n=F_{n-1}+F_{n-2}\quad(n\ge 2)$

右欄では通常の整数で値を表す。

</aside>
</div>

<!--
進行:
呼び出し木で`F_4`の子に`F_3`と`F_2`を書き、`F_3`の子にも`F_2`が現れるところまで展開してもらう。

補足:
フィボナッチ数の再帰では呼び出しが二つに分岐するため、同じ入力が呼び出し木に複数回現れる。
-->

---

# <span class="slide-kind answer">解答 3.2</span>フィボナッチ数　$F_4$（1）　再帰呼び出し

<div class="steps compact">
<div class="step">

<span class="arrow"></span>

$\mathrm{FIB}\,\overline{4}$

<span class="note">入力は4</span>

</div>
<div class="step key">

<span class="arrow">$=_{\beta}$</span>

<mark class="redex">$\mathrm{ADD}\,(\mathrm{FIB}\,\overline{3})\,(\mathrm{FIB}\,\overline{2})$</mark>

<span class="note">0と1の判定はどちらも偽</span>

</div>
<div class="step long-formula">

<span class="arrow">$=_{\beta}$</span>

$\mathrm{ADD}\,(\mathrm{ADD}\,(\mathrm{FIB}\,\overline{2})\,(\mathrm{FIB}\,\overline{1}))\,(\mathrm{FIB}\,\overline{2})$

<span class="note">左の入力3を展開</span>

</div>
</div>

$\mathrm{FIB}\,\overline{2}$が二か所に現れる。同じ値を再利用する仕組みがなければ、二度求める。

---

# <span class="slide-kind answer">解答 3.2</span>フィボナッチ数　$F_4$（2）　基底からの計算


$$
\begin{aligned}
F_2 &= F_1+F_0\\
    &= 1+0=1\\[0.35em]
F_3 &= F_2+F_1\\
    &= 1+1=2\\[0.35em]
F_4 &= F_3+F_2\\
    &= 2+1=3
\end{aligned}
$$
答えは$F_4=3$。呼び出し木では$F_2$が2回、$F_1$が3回、$F_0$が2回現れる。ここでは各入力での値を上から順に求めた。

---

<!-- _header: "" -->
<!-- _class: section -->

<p class="section-num">第4章</p>

# Leanでの検算

- 4.1 簡約順序の指定
- 4.2 簡約順序と停止性
- 4.3 階乗とフィボナッチ数

---

<!-- header: "第4回 › 4. Leanでの検算 › 4.1 簡約順序の指定" -->


# <span class="slide-kind">Lean 導入</span>簡約順序の指定

[Lean Web Editorで演習用コードを開く](https://live.lean-lang.org/#url=https%3A%2F%2Fbem130.github.io%2Flambda-combinator-slides%2Funtyped%2Flecture-04-evaluation.lean)。

例題に使った項は`lc[(λ x. x) (λ u. u)]`である。`lc[...]`の中では、講義と同じようにλとピリオドで抽象を書き、空白で適用を表す。

`reductionTrace`は一手ごとの項を表示する。`normalStep`は正規順序、`valueStep`は値呼びで一手進める。

---

<!-- header: "第4回 › 4. Leanでの検算 › 4.2 簡約順序と停止性" -->


# <span class="slide-kind exercise">Lean 演習 4.2</span>評価戦略による停止性の違い

`discard`は講義で手計算した$(\lambda x.\lambda u.\,u)\,\Omega$である。各方式が最初にどこを簡約するかを規則に沿って説明せよ。各行を`end Lecture04`の直前に入力せよ。

```lean
#eval IO.println (reductionTrace normalStep 3 discard)
#eval IO.println (reductionTrace valueStep 3 discard)
```

正規順序で一手進めた結果と、値呼びで同じ項に戻ることを出力で確かめよ。

---

# <span class="slide-kind answer">Lean 解答 4.2</span>評価戦略による停止性の違い

- 正規順序は式全体を一手で簡約し、`λ u. u`に到達する。
- 値呼びは引数の$\Omega$を先に簡約する。毎回同じ項に戻り、3手で演習用コードの上限に達する。

一手進めても元の項に戻り、同じ箇所が繰り返し選ばれるため、値呼びでは停止しない。

---

<!-- header: "第4回 › 4. Leanでの検算 › 4.3 階乗とフィボナッチ数" -->


# <span class="slide-kind exercise">Lean 演習 4.3</span>階乗とフィボナッチ数の計算

`lc[{FAC} {THREE}]`は$\mathrm{FAC}\,\overline{3}$を表す。`evalNat`は正規順序で簡約し、結果を自然数で表示する。`50000`手で正規形に達しなければ上限到達を表示する。

```lean
#eval evalNat 50000 lc[{FAC} {THREE}]
#eval evalNat 50000 lc[{FIB} {FOUR}]
```

まず手計算の$3!$と$F_4$を確かめよ。次に引数を`FOUR`と`FIVE`に変え、$4!$と$F_5$を求めよ。

---

# <span class="slide-kind answer">Lean 解答 4.3</span>階乗とフィボナッチ数の計算

手計算と同じく、$3!=6$、$F_4=3$になる。

```lean
#eval evalNat 50000 lc[{FAC} {FOUR}]
#eval evalNat 50000 lc[{FIB} {FIVE}]
```

結果は$4!=4\times 6=24$、$F_5=F_4+F_3=3+2=5$である。

---

<!-- header: "第4回 › まとめ" -->

# <span class="slide-kind">講義</span>第4回のまとめ

1. **評価戦略と停止性**　簡約箇所の選び方で、同じ項でも停止するかが変わる。
2. **不動点コンビネータと再帰**　Yで再帰を作り、値呼びではZと分岐の遅延を使う。
3. **再帰関数の計算**　階乗とフィボナッチ数の再帰式をλ項で表した。
4. **Leanでの検算**　停止性を比較し、階乗とフィボナッチ数を求めた。

チャーチ数には操作、リストには畳み込み方、再帰には呼び出し先を関数として渡した。

---

<!-- _class: cover -->
<!-- _header: "" -->

# Q. 計算とは何か

**A. 有限の項を、規則と評価戦略に従って書き換える過程。**

この講義では、数やリスト、分岐や再帰を項として表した。

<small>λ計算で表せる計算は、SKI、イオタ、チューリングマシンでも表せる。</small>

<!--
進行:
第1回の表紙の問いを振り返り、Ωを例に簡約が停止しない場合を確認する。

補足:
各時点の項は有限である。簡約が停止しない場合、簡約列は無限に続く。

参考:
- Peter Selinger, Lecture Notes on the Lambda Calculus, §§1.4, 3.3, 5.2, 7. https://arxiv.org/abs/0804.3434
- Ben Lynn, Crazy L. https://theory.stanford.edu/~blynn/lambda/crazyl.html
-->
