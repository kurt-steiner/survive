#set document(title: "常微分方程")
#set text(
  font: (
    (name: "JetBrains Mono", covers: "latin-in-cjk"),
    "Noto Sans CJK SC",
  ),
  size: 12pt,
)
#set page(margin: 1cm, height: auto)
#set heading(numbering: "1.")
#set enum(
  indent: 1.8em,      // 整体缩进
  body-indent: 0.6em, // 编号与文字间距
)

#outline()

#pagebreak()

#import "@preview/mannot:0.4.0": markul

= 概念

如果用一个函数$F$表示微分方程的话，这个函数的输入为
+ 自变量 $x$
+ 因变量 $y$
+ $y$ 的各阶导数

即
$
  F(x, y, y', y'', dots, y^((n))) = 0
$

这个函数$F$只有一个自变量$x$，我们称其为 *常微分方程*\
对应的，如果有多个自变量，我们称其为 *偏微分方程*

= 一阶常微分方程及其解
== 线性方程

一阶常微分方程 $F(x, y, y')=0$可以写成
$
  y' + p(x) y = Q(x)
$

的形式

我们可以借助线性方程组的形式，先求 $y' + p(x) y = 0$的通解，再求 $y' + p(x) y = Q(x)$ 的特解，再将两个解相加

#grid(
  columns: (3fr, 7fr),
  column-gutter: 0.5cm,

  [
    对于
    $
      y' + p(x) y = 0
    $

    有
    $
      (dif y) / (dif x) = -p(x) y\
      1/y dif y = -p(x) dif x\
      ln abs(y) = integral -p(x) dif x\
      abs(y) = exp(integral -p(x) dif x)
    $

    最终得到 $y = C times exp(integral -p(x) dif x)$
    
  ],

  [
    再是
    $
      y' + p(x) y = Q(x)
    $

    听说是拉格朗日解出了这个方程，但他的解题过程也是瞎猫碰见死耗子，他是这样做的\
    既然已经知道 $y' + p(x) y = 0$ 的通解为 $y = C times e^(integral -p(x) dif x)$，现在把常数$C$替换为$u(x)$\
    有
    $
      y = u(x) times exp(integral -p(x) dif x)
    $
    现在有
    $
      y' = u'(x) times exp(integral -p(x) dif x) + u(x) times exp (integral -p(x) dif x) (-p(x))\
      p(x) y = p(x) times u(x) times exp(integral -p(x) dif x)\
      y' + p(x) y = u'(x) times exp(integral -p(x) dif x) = Q(x)
    $
  ]
)

#v(2em)
整理后，有
$
  u'(x) = Q(x) times exp(integral p(x) dif x)
  u(x) = integral Q(x) times exp(integral p(x) dif x)
$

#line(length: 100%, stroke: black.transparentize(80%))

现在我们可以写出 $y$ 的解形式了，有通解为
$
  y = C times exp(integral -p(x) dif x)
$

有特解为
$
  y = u(x) times exp(integral -p(x) dif x)\
  u(x) = integral Q(x) times exp(integral p(x) dif x)
$

相加有
$
  y = (C + u(x)) times exp(integral -p(x) dif x)
$

压根就不需要死记硬背，当场推导一遍就行

== 伯努利方程及其解

#grid(
  columns: (3fr, 7fr),
  column-gutter: 0.5cm,
  [
    伯努利方程的形式是
    $
      y' + p(x) y = Q(x) y^n
    $

    其中 $n != 0, 1$

  ],

  [
    如果 $n=1$，有 $y' + p(x) y = Q(x) y$，这是另外一种形式的
    $
      y' + p(x) y = 0
    $

    如果 $n=0$，有 $y' + p(x) y = Q(x)$，这刚好是上面的线性方程
  ]
)

#v(2em)

#grid(
  columns: (7fr, 3fr),
  column-gutter: 0.5cm,
  [
    要对其求解，我们整理一下形式，对整个算式除以一个 $y^n$
    $
      y' y^(-n) + p(x) y^(1-n) = Q(x)
    $


    对于$y^(1-n)$，有
    $
      (y^(1-n))' = (1-n) times y^(-n) times y'
    $

    于是我们设
    $
      z = 1 / (1-n) times y^(1-n)
    $

    此时有
    $
      z' + p(x) (1 - n) z = Q(x)
    $

  ],
  [
    #v(5em)
    对于
    $
      y' + p(x) y = Q(x)
    $

    解为
    $
      y = (C + u(x)) exp (integral -p(x) dif x)\
      u(x) = integral Q(x) times exp(integral p(x) dif x)
    $
  ]
)

代入，有
$
  y^(1-n) = exp(integral - frac(1, 1-n) p(x) dif x) times (C + integral (1 -n) times Q(x) times exp(integral frac(1, 1-n)  p(x) dif x) dif x)
$

= 二阶常微分线性方程 与 二阶常系数齐次线性微分方程

在考研数学中，我们不讨论 二阶线性微分方程的解，对于这种方程

#grid(
  columns: (5fr, 5fr),
  [
    有齐次方程形式
    $
      y'' + p(x) y' + q(x) y = 0
    $

  ],
  [
    有非齐次方程形式
    $
      y'' + p(x) y' + q(x) y = f(x)
    $
  ]
)

#highlight[我们要重点探讨的是 —— 常系数齐次线性微分方程，并对其求解]\
即上述方程中的 $p(x), q(x)$ 为常数，此时

#grid(
  columns: (5fr, 5fr),
  [
    有齐次方程形式
    $
      y'' + p y' + q y = 0
    $

  ],
  [
    有非齐次方程形式
    $
      y'' + p y' + q y = f(x)
    $
  ]
)

== 齐次方程求解
#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,
  [
    要对其求解，设$y = c times e^(r x), c != 0$，此时
    $
      y' = c times r e^(r x)\
      y'' = c times r^2 e^(r x)
    $
  ],

  [
    代入后，有
    $
      c times e^(r x) (r^2 + p r + q) = 0
    $

    两边等式成立时，$r^2 + p r + q = 0$，这个方程称之为 #highlight[特征方程]
  ]
)


我们可以对特征方程进行讨论其解$r_1, r_2$，进一步找到$y$的解\
对于二元一次方程，如果

#underline(stroke: blue + 2pt)[有两个实根] $r_1 "," r_2$，且$r_1 != r_2$\
有$y_1 = c times e^(r_1 x), y_2 = c times e^(r_2 x)$，组合两个解，有
#align(center)[
  #block(stroke: blue + 2pt, inset: 8pt)[
    $
      y = c_1 e^(r_1 x) + c_2 e^(r_2 x)
    $
  ]
]

#underline(stroke: blue + 2pt)[有两个一样的根] $r_1 = r_2$
有$y_1 = c times e^(r x), y_2 = c times u(x) times e^(r x)$(需要两个不同的解来唯一确定解)\
对于$y_2$，将$y_2, y_2', y_2''$代入到$y'' + p y' + q y = 0$，有
$
  c times (u'' e^(r x) + u' r e^(r x) + u' r e^(r x) + u r^2 e^(r x) + u' e^(r x) p + u r e^(r x) p + q u e^(r x)) =0
$
经过整理后，有
$
  u'' + u' (2r + p) + u (r^2 + p r + q) = 0
$

我们用韦达定理，得到 $r_1 + r_2 = 2r = -p$\
并且已经有$r^2 + p r + q = 0$，于是我们得到 $u'' = 0$\
为了简单期间，干脆让 $u(x) = x$，于是 $y_2 = x e^(r x)$，组合两个解，得到
#align(center)[
  #block(stroke: blue + 2pt, inset: 8pt)[
  $
    y = c_1 e^(r x) + c_2 x e^(r x) = (c_1 + c_2 x) e^(r x)
  $
  ]
]

#underline(stroke: blue + 2pt)[没有实根，有共轭复根] $r_1 = a + i b, r_2 = a - i b$\
根据欧拉公式，有
$e^(i theta) = cos(theta) + i sin(theta)$\
于是
$
  &e^(r_1 x) = e^((a + i b) x) = e^(a x) times (cos(b x) + i sin(b x))&\
  &e^(r_2 x) = e^((a - i b) x) = e^(a x) times frac(1, cos(b x) + i sin(b x)) = e^(a x) times (cos(b x) - i sin(b x))&
$

但是我们要求的是实数解，好在可以对解进行组合，有 $y = c_1 y_1 + c_2 y_2$\
再次构造两个解
$
  y_3 = frac(y_1 + y_2, 2)  = e^(a x) times cos(b x)\
  y_4 = frac(y_1 - y_2, 2 i) = e^(a x) times sin(b x)
$

再次组合，得到
#align(center)[
  #block(stroke: blue + 2pt, inset: 8pt)[
    $
      y = e^(a x)(c_1 cos(b x) + c_2 sin(b x))
    $
  ]
]

== 非齐次方程求解

非齐次方程的形式为
$
  y'' + p y' + q y = f(x)
$

我们已经知道了 $y'' + p y' + q y = 0$ 的通解，那么我们只要知道 $y'' + p y' + q y = f(x)$ 的特解 $y^*$，并将两个解组合，就能得到方程的解

但是这种方程的求解实在让人无从下手，目前我们的方法主要靠猜，并且是对照$f(x)$的形式，对特解$y^*$进行推导
对于$f(x)$有两种形式

#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,

  [
    第一种形式，当 $markul(f(x) = e^(lambda x) times P_m(x), #blue, stroke: #(thickness: 2pt))$ 时

    推测 $y^* = e^(lambda x) times Q_m(x) times x^k$
  ],
  [
    第二种形式，当 $markul(f(x) = e^(alpha x) times (P_i (x) cos(beta x) + P_j (x) sin(beta x)), #blue, stroke: #(thickness: 2pt))$ 时

    推测 $y^* = e^(alpha x) times [R_m ^1 (x) cos(beta x) + R_m ^2 (x) sin(beta x)] times x^k$\
    其中 $m = max(i, j)$
  ]
)

观察其形式，我们发现 $f(x)$ 可以表示为 $e^(lambda x)$ 和 $P_m (x)$，而通解形式添加了一个 $x^k$\
其中$k$的取值也是对照$f(x)$的，
#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    在第一种形式下，对照特征方程$r^2 + p r + q = 0$，当
    + $lambda$ 为单根时，$k=1$
    + $lambda$ 为双根时，$k=2$
    + $lambda$ 不是根时，$k=0$
  ],
  [
    在第二种形势下，对照特征方程$r^2 + p r + q = 0$，当
    + $alpha + i beta$ 是根时，$k=1$
    + $alpha + i beta$ 不是根，$k=0$
  ]
)

= 欧拉方程

我也不知道这个方程能干嘛用，总感觉是用来整活的\
有函数$f(x, y, n)$为
$
  f(x, y, n) = x^n y^((n))
$

设$x = c times e^t$，并对$n$取不同值时，有
#grid(
  columns: (2fr, 3fr, 3fr),
  column-gutter: 0.3cm,
  [
    $
    frac(dif y, dif t) = frac(dif y, dif x) times frac(dif x, dif t) = y' times x
    $
  ],
  [
    $
      frac(dif^2 y, dif t^2) = frac(dif (frac(dif y, dif t)), dif t) = frac(dif (frac(dif y, dif t)), dif x) times frac(dif x, dif t)\
      = (y' dot x)' dot (dif x) / (dif t)\
      = (y'' x + y') dot x = x^2 y'' + x y'
    $
  ],
  [
    $
      frac(dif^3 y, dif t^3) = frac( dif (frac(dif^2 y, dif t^2)), dif t) = frac(dif (frac(dif^2 y, dif t^2)), dif x) times frac(dif x, dif t)\
      = (x^2y'' + x y')' times x\
      = x^3 y^((3)) + 3 x^2 y^((2)) + x y^((1))
    $
  ]
)

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    整理一遍，有
    $
      &x y^((1)) = frac(dif y, dif t)&\
      &x^2 y^((2)) = frac(dif^2 y, dif t^2) - frac(dif y, dif t)&\
      &x^3 y^((3)) = frac(dif^3 y, dif t^3) - 3 frac(dif^2 y, dif t^2) + 2 frac(dif y, dif t)&
    $
  ],

  [
    这种形式好像是
    $
      &x = x&\
      &x(x - 1) = x^2 - x&\
      &x(x - 1)(x-2) = x^3 - 3x^2 + 2x&
    $
  ]
)

#v(2em)
这就是那个欧拉方程的算子想说的东西，有时候数学语言压根不是人能看懂的，还是得自己推导一遍才能懂\
这里我是用编程函数来模拟的
