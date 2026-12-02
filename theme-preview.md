---
marp: true
theme: lecture-dark
paginate: true
size: 16:9
title: SKIコンビネータ
---

<!-- _class: cover -->

# SKIコンビネータ

第二回　コンビネータとイオタ

---

# <span class="slide-kind">講義</span>λ項としての $S$・$K$・$I$

記号 $\mathrel{:=}$ は、左辺の名前を右辺の式で定義することを表す。

- $I \mathrel{:=} \lambda x.\,x$
- $K \mathrel{:=} \lambda x.\,\lambda y.\,x$
- $S \mathrel{:=} \lambda x.\,\lambda y.\,\lambda z.\,x\,z\,(y\,z)$

たとえば $(\lambda x.\,x)\,a \xrightarrow{\beta} a$ は、β簡約の一手を表す。

---

# <span class="slide-kind">講義</span>SKIの簡約規則

適用は左結合とする。$M\,N\,L$ は $(M\,N)\,L$ の省略形である。

- $I\,x \to x$
- $K\,x\,y \to x$
- $S\,x\,y\,z \to x\,z\,(y\,z)$

規則の $x$、$y$、$z$ には、括弧で囲んだ式も入る。

---

# <span class="slide-kind exercise">演習</span>$S$ と $K$ の組み合わせ

<div class="split">
<div>
<div class="target-expr">

$S\,K\,K\,a$

</div>

一手ずつ簡約せよ。各手で使った規則と、書き換えた箇所を示せ。

</div>
<aside class="ref-box">
<h2 class="ref-title">使う規則</h2>

$K\,x\,y \to x$  
$S\,x\,y\,z \to x\,z\,(y\,z)$

$M\,N\,L = (M\,N)\,L$

</aside>
</div>

---

# <span class="slide-kind answer">解答</span>$S$ と $K$ の組み合わせ

<div class="steps">
<div class="step">
<span class="arrow"></span>

$S\,K\,K\,a$

<span class="note">元の式</span>

</div>
<div class="step key">
<span class="arrow">→</span>

<mark class="redex">$K\,a\,(K\,a)$</mark>

<span class="note">$S$ の規則で $a$ を両方の $K$ に渡す</span>

</div>
<div class="step">
<span class="arrow">→</span>

<mark class="changed">$a$</mark>

<span class="note">外側の $K$ が第2引数 $(K\,a)$ を捨てる</span>

</div>
</div>

$S\,K\,K$ は、任意の引数 $a$ を受け取ると $a$ に簡約する。この働きは $I$ と同じである。
