#set document(title: "线面积分的补充")
#set text(
  font: (
    (name: "JetBrains Mono", covers: "latin-in-cjk"),
    "Noto Sans CJK SC",
  ),
  size: 10pt,
)

#set page(margin: 1cm, height: auto)
#set enum(
  indent: 1.8em,      // 整体缩进
  body-indent: 0.6em, // 编号与文字间距
)

#set heading(numbering: "1.")

#outline()
#pagebreak()

#import "@preview/cetz:0.5.2": canvas, draw

//#set par(first-line-indent: (amount: 2em, all: true))

= 格林公式的推导

== 介绍

在第二类曲线积分(变力做功)中有一种特殊情况，即封闭曲线的情况，我们回顾下书上讲了什么东西\
对力$arrow(F)$有 $F(x, y) = (P(x, y), Q(x, y))$，其中$P,Q$分别是$arrow(F)$ 在$x$轴的分量和在$y$轴的分量\
在#highlight[分段光滑的，封闭的]曲线$L$上做功，有
$
  W = integral.cont_L P dif x + Q dif y
$\
并且书上告诉我们，这种形式的曲线积分可以转化为二重积分，可以表示为
$
  integral.cont_L P dif x + Q dif y = integral.double _D (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y )
$\
其中 积分区域$D$是封闭曲线$L$围成的闭合区域\
*补充* 我们规定曲线方向为#highlight[逆时针]时，数值取正号

== 推导

我们先换一种简单的形式，假设封闭曲线$L$围成了一个矩形，在$x O y$平面上有



#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    #canvas({
    import draw: *;

    let arrow = (mark: (end: "stealth", fill: blue))
    

    line((0, 0), (5, 0), ..arrow)
    line((0, 0), (0, 5), ..arrow)
    content((5.3, 0), $x$)
    content((0, 5.3), $y$)
    content((-0.3, -0.3), $O$)

    

    line((1, 1), (4, 1), ..arrow, stroke: blue)
    line((4, 1), (4, 4), ..arrow, stroke: blue)
    line((4, 4), (1, 4), ..arrow, stroke: blue)
    line((1, 4), (1, 1), ..arrow, stroke: blue)

    content((1 - 0.2, 1-0.2), $A$)
    content((4 + 0.2, 1-0.2), $B$)
    content((4 + 0.2, 4+0.2), $C$)
    content((1 - 0.2, 4 + 0.2), $D$)

    line((1, 1), (1, 0), stroke: (dash: "dashed"))
    content((1, -0.2), $x=a$)
    line((4, 1), (4, 0), stroke: (dash: "dashed"))
    content((4, -0.2), $x = b$)

    line((0, 1), (1, 1), stroke: (dash: "dashed"))
    content((-0.6, 1), $y=c$)
    line((0, 4), (1, 4), stroke: (dash: "dashed"))
    content((-0.6, 4), $y=d$)
  })
  ],
  [
    在正方向(逆时针)方向，曲线$L$经过\
    $A(a, c) -> B(b, c) -> C(b, d) -> D(a, d)$

    并且作用在 $x$ 轴方向上的力依然是 $F_x = P(x, y)$\
    作用在 $y$ 轴方向上的力依然是 $F_y = Q(x, y)$

    那么正方向做的功是
    $
      W(A -> B) = integral_(x = a)^(x=b) P(x, c) dif x "    "
      W(B -> C) = integral_(y=c)^(y=d) Q(b, y) dif y\
      W(C -> D) = integral_(x=b)^(x=a) P(x, d) dif x "    "     W(D -> A) = integral_(y=d)^(y=c) Q(a, y) dif y
    $
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    经过整理，我们发现在 $x$ 轴方向上做的功是
    $
      &W(A -> B) + W(C -> D)& \
      &= integral_(x = a)^(x=b)P(x, c) dif x - integral_(x=a)^(x = b) P(x, d) dif x&\
      &= integral_(x = a)^(x=b) (P(x, c) - P(x, d)) dif x&
    $

    逆用牛顿-莱布尼茨公式，有
    $
      P(x, c)- P(x, d) = integral_(y=d)^(y=c) frac(partial P, partial y) dif y = - integral_(y=c)^(y=d) frac(partial P, partial y) dif y
    $
    从而有
    $
      W(A -> B) + W(C -> D)
      &= integral_(x=a)^(x=b) dif x integral_(y=c)^(y=d)-frac(partial P, partial y) dif y&\
      &= integral.double_(D) -frac(partial P, partial y) dif x dif y&
      
    $

    我们发现$x$轴方向上做的功 刚好是在这个矩形区域内的对函数$-frac(partial P, partial y)$进行二重积分\
  ],

  [
    同样的，我们也能推导出 $y$轴方向上做的功 是在矩形区域内对函数$frac(partial Q, partial x)$进行二重积分，即
    $
      &W(B -> C) + W(D -> A)&\
      &=integral_(y=c)^(y=d)Q(b, y) dif y - integral_(y=c)^(y=d) Q(a, y) dif y&\
      &=integral_(y=c)^(y=d) dif y integral_(x=a)^(x=b) frac(partial Q, partial x) dif x&\
      &=integral.double_D frac(partial Q, partial x) dif x dif y&
    $
  ]
)


#line(length: 100%, stroke: black.transparentize(80%))

将两个方向的做功相加，有
$
  W = integral.double_D (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y
$

这刚好和格林公式的形式相同，那我们能由此推广到不规则的闭合曲线吗？\

#grid(
  columns: (4fr, 6fr),
  column-gutter: 1cm,
  [
    其实可以，在闭合曲线(以单位圆为例)围成的区域$D$中，可以将区域$D$看作是无穷多的小矩形构成的
    #canvas({
      import draw: *;
      grid((-2, -2), (2, 2), step: 0.4, stroke: black.transparentize(80%) + 0.5pt)
      circle((0, 0), radius: 2)
    })
  ],

  [
    在相邻的矩形中，对各个矩形的线积分有
    #canvas({
      import draw: *;

      let arrow = (mark: (end: "stealth", fill: black))

      
    

      for row in (0, 1, 2, 3) {
        for col in (0, 1, 2, 3) {
          let a = (row, col)
          let b = (row + 1, col)
          let c = (row + 1, col + 1)
          let d = (row, col + 1)


          line(a, b, ..arrow)
          line(b, c, ..arrow)
          line(c, d, ..arrow)
          line(d, a, ..arrow)
        }
      }
    })

    可以看到，内部的做功被一一抵消，有效的做功是在边界上的，即 #highlight[*对每个矩形区域的二重积分总和*] 与 #highlight[*对封闭曲线的线积分*] 是等价的，这样就可以证明格林公式了

  ]
)


= 斯托克斯公式

原先的格林公式中，封闭曲线是在二维平面上的，如果曲线是在三维空间中的呢？应该使用斯托克斯公式，把第二类线积分转为第二类面积分\
在三维空间中，
+ #highlight[分段光滑，封闭的]曲线$L$围成了闭合区域$D$
+ 曲线的方向 与 闭合区域的方向 符合 右手定则，即初中学过的右手螺旋定理 
+ 有变力$arrow(F) = (P(x, y, z), Q(x, y, z), R(x, y, z))$，\
+ 规定正方向为 ——— 从$z > 0$上往$z<0$看，曲线方向为逆时针；当曲线方向为正时，计算出积分结果后不需要取反

那么$arrow(F)$在这个曲线$L$上的做功可以表示为
$
  integral.cont_L P dif x + Q dif y + R dif z = integral.double_(D) mat(
    dif y dif z, dif x dif z, dif x dif y; 
    frac(partial, partial x), frac(partial, partial y), frac(partial, partial z);
    P, Q, R) \
    = integral.double_(D) (frac(partial R, partial y) - frac(partial Q, partial z)) dif y dif z + (frac(partial R, partial x) - frac(partial P, partial z)) dif x dif z + (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y
$

其中这个类似行列式的东西，不需要真的像行列式那样展开算式\
并且对每个积分部分也要考虑正负，参考曲面法向量各个分量的正负

#line(length: 100%, stroke: black.transparentize(80%))

看到这有个类似行列式计算的东西
$
 mat(
    dif y dif z, dif x dif z, dif x dif y; 
    frac(partial, partial x), frac(partial, partial y), frac(partial, partial z);
    P, Q, R) 
$

我们说 斯托克斯公式 是由 格林公式 升维得到的，那如何用这个行列式表示格林公式呢？
$
  mat(
    dif y dif z, dif x dif z, dif x dif y; 
    frac(partial, partial x), frac(partial, partial y), 0;
    P, Q, 0
  )
$

展开后，得到
$
  (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y
$

刚好是格林公式中的微元

= 高斯公式

#grid(
  columns: (8fr, 2fr),
  column-gutter: 0.5cm,
  [
    高斯公式将第二类曲面积分转为了体积积分\
    我们知道第二类曲面积分 其实求的是 在曲面上的通量，\
    有流量$arrow(F) = (P(x, y, z), Q(x, y, z), R(x, y, z))$，\
    那么在曲面$sum$上的通量为
    $
      "Flux" = integral.double_(sum) P dif y dif z + Q dif x dif z + R dif x dif y
    $

    现在我们先简化讨论情况，用圆柱体的表面来作为封闭曲面$sum$，我们来求$arrow(F)$通过$sum$的通量
  ],

  [
    #canvas({
      import draw: *;

      let arrow = (mark: (end: "stealth", fill: black))

      arc((0, 3), start: 0deg, stop: 360deg, radius: (1.75, 0.5))
      arc((0, 0), start: 0deg, stop: -180deg, radius: (1.75, 0.5))

      line((0, 3), (0, 0))
      line((-3.5, 3), (-3.5, 0))

      
    })
  ]
)


== 曲面侧面的通量

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    我们先把视角转到二维平面上，取 曲面的$x O y$截面$D$，有

    + 流量$arrow(F) = (P(x, y), R(x, y))$
    + 规定正方向朝曲面外侧(也就是说曲线的环绕方向无所谓了)

    #import "@preview/cetz:0.5.2": canvas, draw

    #canvas({
      import draw: *;
      let arrow = (mark: (end: "stealth", fill: blue))
      let origin = (0, 0)

      line(origin, (4, 0), ..arrow)
      line(origin, (0, 4), ..arrow)

      content((4.2, 0), $x$)
      content((0, 4.2), $y$)

      circle((1.5, 1.5), radius: 1)

      line((1.5, 2.5), (3, 3), ..arrow, stroke: blue)
      content((3.3, 3.3), $F$)

      line((1.5, 2.5), (1.5, 3.3), ..arrow)
      content((1.5, 3.5), $n$)

      content((1.5, 2.2), $A$)
    })
  ],

  [
    在$A$点处的通量，应该是$arrow(F) dot arrow(n)$，其中$arrow(n)$在$A$处单位化的法向量\
    而在$A$处的切向量是$(dif x, dif y)$，那么法向量可以是 $(dif y, -dif x)$，那么通量是
    $
      arrow(F) dot arrow(n) = P dif y - Q dif x
    $

    那么如何求这整个曲线 朝外的通量呢？需要进行线积分\
    而我们有*格林公式*能将线积分转为二重积分，有
    $
      f(P, Q) = integral_L P dif x + Q dif y = integral.double_(D) (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y
    $

    整个通过截面$D$的通量为
    $
      f(P, -Q) = integral.double_(D) (frac(partial P, partial x) + frac(partial Q, partial y)) dif x dif y
    $

  ]
)

#line(length: 100%, stroke: black.transparentize(80%))

接下来，我们对 $x O y$ 截面的通量在$z$方向上进行积分，有$z in (z_1, z_2)$，得到
$
  integral_(z_1)^(z_2) (integral.double_(D) (frac(partial P, partial x) + frac(partial Q, partial y)) dif x dif y) dif z = integral.triple_(sum) (frac(partial P, partial x) + frac(partial Q, partial y)) dif x dif y dif z
$


== 曲面上下面的通量

#grid(
  columns: (3fr, 7fr),
  column-gutter: 2cm,

  [
    我们还漏了在 $z$ 方向上的通量，曲面中有上下表面，我们把 向量场和曲面 画出来

    #canvas({
      import draw: *;

      let arrow = (mark: (end: "stealth", fill: blue))

      arc((0, 3), start: 0deg, stop: 360deg, radius: (1.75, 0.5))
      arc((0, 0), start: 0deg, stop: -180deg, radius: (1.75, 0.5))

      line((0, 3), (0, 0))
      line((-3.5, 3), (-3.5, 0))

      line((-1, -1), (-1, 0), ..arrow, stroke: blue)
      line((-2, -1), (-2, 0), ..arrow, stroke: blue)
      line((-3, -1), (-3, 0), ..arrow, stroke: blue)

      line((-1, 3), (-1, 4), ..arrow, stroke: blue)
      line((-2, 3), (-2, 4), ..arrow, stroke: blue)
      line((-3, 3), (-3, 4), ..arrow, stroke: blue)
    })
    
  ],

  [
    那么在通过上表面 $z=z_2$的通量是
    $
      "Flux"("up") = integral.double_("上表面")  R(x, y, z_2) dif x dif y
    $
    通过下表面$z=z_1$的通量是
    $
      "Flux"("down") = integral.double_("下表面")  R(x, y, z_1) dif x dif y
    $

    那么等效的通量应该是上表面减去下表面的通量(上表面和下表面的面积是一样的)，有
    $
      "Flux" = integral.double_(D) (R(x, y, z_2) - R(x, y, z_1)) dif x dif y \
      = integral.double_(D) (integral_(z_1)^(z_2) (partial R(x, y, z)) / (partial z) dif z) dif x dif y\
      = integral.triple_(sum) (partial R) / (partial z) dif x dif y dif z

    $
  ]
)

== 结论

侧面和上下面的通量相加，刚好有
$
  "Flux" = integral.triple_(sum) (frac(partial P, partial x) + frac(partial Q, partial y) + frac(partial R, partial z)) dif x dif y dif z
$

既然通过圆柱体表面的通量已经求完了，不规则的三维曲面呢？其实积分形式都是一样的，类似格林公式的推导\

#grid(
  columns: (3fr, 7fr),
  column-gutter: 1cm,

  [
    #canvas({
      import draw: *;

      let arrow = (mark: (end: "stealth", fill: red))

      circle((0, 0), radius: 1)
      line((0, 0), (1.2, 0), ..arrow, stroke: red)

      circle((2.5, 0), radius: 1)
      line((2.5, 0), (1.2, 0), ..arrow, stroke: red)
    })
  ],

  [
    我们可以将曲面看成无穷多个圆柱体组合而成的，在相邻的圆柱体侧面，内部的通量都被抵消了，只有外侧曲面的通量有效\
    那么 通过 #highlight[所有圆柱体的通量(即通过曲面的通量)的积分形式] 与 #highlight[通过曲面通量的积分形式是一样的]\
    即 体积积分 等价于 第二类曲面积分
  ]
)
