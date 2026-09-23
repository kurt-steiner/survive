#set document(title: "多元函数微分学")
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

#image("/images/image-14.png")

= 一元函数概念的推广

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    在一元函数$y=f(x)$中，在$x=x_0$时\
    #underline(stroke: blue + 2pt)[有极限的定义为]
    $
      lim_(x -> x_0) f(x)
    $

    #underline(stroke: blue + 2pt)[有微分的定义为(可微的等价形式)]
    $
      Delta y = f'(x_0) Delta x + o(Delta x)
    $

    #underline(stroke: blue + 2pt)[有导数的定义为]
    $
      f'(x_0) = frac(f(x_0 + Delta x) - f(x_0), Delta x)
    $
  ],

  [
    而在多元函数中$z=f(x, y)$，有

    #underline(stroke: blue + 2pt)[有极限的推广——重极限]
    $
      lim_(x -> x_0, y -> y_0) f(x, y)
    $

    #underline(stroke: blue + 2pt)[微分 -> 全微分]
    $
      dif z &= f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0)&
      \ &= frac(partial f, partial x) Delta x + frac(partial f, partial y) Delta y + o(rho)&\
      rho &= sqrt((Delta x)^2 + (Delta y)^2)&
    $
    

    #underline(stroke: blue + 2pt)[导数 -> 偏导数 x,y]
    $
      f'_x(x_0, y) = lim_(Delta x -> 0) frac(f(x_0 + Delta x, y) - f(x_0, y), Delta x)\
      f'_y(x, y_0) = lim_(Delta y -> 0) frac(f(x, y + Delta y) - f(x, y_0), Delta y)\
    $
  ]
)


#v(2em)
特别的，参考一元函数的可微形式
$
  Delta y = f(x_0 + Delta x) - f(x_0) = f'(x_0) Delta x + o(Delta x)
$

写成高阶无穷小的形式为
$
  frac(f(x_0 + Delta) - f(x_0) - f'(x_0)Delta x, Delta x) = 0
$

#underline(stroke: red + 2pt)[判断多元函数可微的形式是]
$
  Delta z &= f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0)& \
  &= f'_x (x_0, y_0) Delta x + f'_y (x_0, y_0) Delta y + o(rho)&\

  rho &= sqrt((Delta x)^2 + (Delta y)^2)&
$

写成高阶无穷小的形式为
$
  frac(f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0) - f'_x (x_0, y_0) Delta x - f'_y (x_0, y_0) Delta y, rho) = 0
$

并且需要 $f'_x (x_0, y_0), f'_y (x_0, y_0)$存在


== 导数 -> 方向导数

在一元函数中(dimension=2)，导数的方向只有一维，而在二元函数中(dimension=3)，导数的方向有二维\
但我们知道，在二维空间中，不只有$x$轴和$y$轴，就好像方向不只有东南西北，还有东南东北等方向

#grid(
  columns: (3fr, 7fr),
  column-gutter: 0.5cm,
  [
    #v(4em)
    #image("/images/image-15.png")
  ],

  [
    以左边的图像为例，在$x O y$面，蓝色截面的投影有
    #import "@preview/cetz:0.5.2": canvas, draw
    #canvas({
      import draw: *;

      let arrow = (mark: (end: "stealth", fill: blue))
      let origin = (0, 0)


      line(origin, (0, 4), ..arrow, stroke: (dash: "dashed", paint: blue))
      line(origin, (4, 0), ..arrow, stroke: (dash: "dashed", paint: blue))

      line(origin, (3, 3), ..arrow, stroke: blue + 2pt)

      arc(origin, anchor: "origin", start: 0deg, stop: 45deg, radius: 1, stroke: blue + 1pt)
      arc(origin, anchor: "origin", start: 45deg, stop: 90deg, radius: 1.5, stroke: blue + 1pt)

      content((1.5, 0.5), $alpha$)
      content((0.8, 2), $beta$)

      content((3.4, 3), $P$)
    })
  ]
)

假设在*截面的方向*上的单位向量为$(cos(alpha), cos(beta))$，有点$P(x_0, y_0)$\
我们想要求在这个方向上对$P$的导数，那么

对于$z = f(x, y)$在$(x_0, y_0, f(x_0, y_0))$的增量(全微分)有
$
  dif z &= lim_(Delta x -> 0\ Delta y -> 0) f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0)& \
  &= f(x_0, y_0 + Delta y) + f'_x (x_0, y_0) dif x - f(x_0, y_0)&\
  &= f(x_ 0, y_0) + f'_y (x_0, y_0) dif y + f'_x (x_0, y_0) dif x - f(x_0, y_0)&\
  &= f'_x (x_0, y_0) dif x + f'_y (x_0, y_0) dif y&
$

在这个方向上取微元长度$t = sqrt((dif x)^2 + (dif y)^2)$，现在在这个方向上的导数是
$
  &frac(f(x_0 + t cos(alpha), y_0 + t sin(alpha)) - f(x_0, y_0), t)& \
  = &frac(f'_x (x_0, y_0) t cos(alpha) + f'_y (x_0, y_0) t sin(alpha), t)&\
  = &f'_x cos(alpha) + f'_y sin(alpha)&

$

== 连续，可微和偏导



#grid(
  columns: (3fr, 7fr),
  column-gutter: 1cm,
  [
    #image("/images/image-16.png")
  ],
  [
    在一元函数中，我们讨论过 连续，可微和偏导，不过多赘述
  ]
)

#grid(
  columns: (3fr, 7fr),
  column-gutter: 1cm,
  [
    #v(4em)
    #image("/images/image-17.png")
  ],
  [
    而在多元函数中，情况有所不同\
    #underline(stroke: blue + 1pt)[首先是 连续和偏导存在不能互相印证]，我们前面提到过 ——#quote[但我们知道，在二维空间中，不只有$x$轴和$y$轴，就好像方向不只有东南西北，还有东南东北等方向]\
    #underline(stroke: red+1pt)[偏导数]只是在$x$轴和$y$轴方向的导数，但他没有说明类似$y=x$方向的导数，而#underline(stroke: red+1pt)[连续]是整个函数图像的属性

    #underline(stroke: blue + 1pt)[再是*可微*与*偏导*之间的关系]，我们在前面给出过可微的形式
    $
      f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0) = f'_x (x_0, y_0) Delta x + f'_y (x_0, y_0) Delta y + o(rho)\

      rho = sqrt((Delta x)^2 + (Delta y)^2)
    $

    TODO
  ]
)


= 全微分的计算

== 一般函数

对于一般形式的函数，如$z=f(x, y)$，其全微分为
$
  dif f = frac(partial f, partial x) dif x + frac(partial f, partial x) dif y
$

== 复合函数

#grid(
  columns: (8fr, 2fr),
  column-gutter: 0.5cm,
  [
    对于函数 $z = f(u, v)$，有$u = u(x, y)$与$v=v(x, y)$

    $f$对$u, v$的全微分有
    $
      dif f = frac(partial f, partial u) dif u + frac(partial f, partial v) dif v
    $

    对$x,y$的全微分可以通过链式法则得出，有
    $
      &frac(partial f, partial x) = frac(partial f, partial u) frac(partial u, partial x) + frac(partial f, partial v) frac(partial v, partial x)&\
      &frac(partial f, partial y) = frac(partial f, partial u) frac(partial u, partial y) + frac(partial f, partial v) frac(partial v, partial y)&
    $

    最终有
    $
      dif f = frac(partial f, partial x) dif x + frac(partial f, partial y) dif y
    $
  ],
  [
    #image("/images/多元函数微分.drawio.png")
  ]
)

== 隐函数

如果我们不能将函数写成$z = f(x, y)$这样的形式，比如$z + e^z = x y$\
这个时候我们该如何求出全微分呢？

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    === 方法一

    还是以 $z + e^z = x y$为例，我们将两边对$x$求偏导数，(此时将$y$看作常数)，有
    $
      frac(partial z, partial x) + e^z times frac(partial z, partial x) = y
    $

    得到
    $
      frac(partial z, partial x) = frac(y, 1 + e^z)
    $

    同样的，我们可以得到对$y$的偏导数，有
    $
      frac(partial z, partial y) = frac(x, 1 + e^z)
    $

  ],

  [
    === 方法二

    我们可以构造一个函数 $F(x, y, z) = 0$，有
    $
      F(x, y, z) = z + e^z - x y = 0
    $

    此时，无论$x,y,z$取什么值，都有全微分 $dif F = 0$\
    从而有
    $
      dif F = frac(partial F, partial x) dif x + frac(partial F, partial y) dif y + frac(partial F, partial z) dif z = 0
    $

    而对于$dif z$来说，有
    $
      dif z = frac(partial z, partial x) dif x + frac(partial z, partial y) dif y
    $

    代入上面的$dif F$，有
    $
      dif F = frac(partial F, partial x) dif x + frac(partial F, partial y) dif y + frac(partial F, partial z) times (frac(partial z, partial x) dif x + frac(partial z, partial y) dif y) = 0
    $

    整理，有
    $
      (frac(partial F, partial x) + frac(partial F, partial z) times frac(partial z, partial x)) dif x + (frac(partial F, partial y) + frac(partial F, partial z) times frac(partial z, partial y)) dif y = 0
    $

    注意，等式恒为0，也就是说$dif x, dif y$的系数是0，于是
    $
      frac(partial F, partial x) + frac(partial F, partial z) times frac(partial z, partial x) = 0 \
      frac(partial F, partial y) + frac(partial F, partial z) times frac(partial z, partial y) = 0
    $

    整理，有
    $
      frac(partial z, partial x) = -frac(F'_x, F'_z) "  " frac(partial z, partial y) = -frac(F'_y, F'_z)
    $
  ]
)





= 多元函数的极值

== 无条件极值

在一元函数中求极值时，需要找到一个驻点$x_0$，即$f'(x_0) = 0$\
再看驻点的二阶导数，判断是极大值还是极小值

而在多元函数中求极值时，需要找到驻点$(x_0, y_0)$，有$f'_x (x_0, y_0) = 0, f'_y (x_0, y_0) = 0$\
而使用二阶函数判断极值类型时，有些许不同

在$(x_0, y_0)$处，对函数用#highlight[二阶泰勒级数]进行拟合，\
在$x=x_0$处，对$f(x, y)$进行二阶展开，有
$
  f(x, y) = f(x_0, y) + f'_x (x_0, y) ( x - x_0)  + frac(f''_(x x)(x_0, y), 2!) (x - x_0)^2 + o(x - x_0)^2
$

再对$f(x_0, y)$在$y=y_0$处进行二阶展开，有
$
  f(x_0, y) = f(x_0, y_0) + f'_y (x_0, y_0) (y - y_0) + frac(f''_(y y)(x_0, y_0), 2!) (y - y_0)^2 + o(y - y_0)^2
$

再对$f'_x (x_0, y)$在$y=y_0$处进行二阶展开，有
$
  f'_x (x_0, y) = f'_x (x_0, y_0) + f'' _(x y) (x_0, y_0)(y - y_0)
$

再对$f''_(x x)(x_0, y)$在$y=y_0$处进行二阶展开，是其本身\
现在有
$
  f(x, y) = f(x_0, y_0) 
  + f' _(y)(x_0, y_0) (y - y_0) + \
  1/2 f'' _(y y) (x_0, y_0)(y - y_0)^2 + \
  f' _x (x_0, y_0) + f'' _(x y)(x_0, y_0)(x - x_0) (y - y_0) + \
  1/2 f''_(x x)(x_0, y_0)(x - x_0)^2
$

还有一阶偏导数为0，现在有增量为
$
  Delta z = f(x, y) - f(x_0, y_0) = 1/2 (f''_(x x) times (x - x_0)^2 + f''_(x y) times (x - x_0) (y - y_0) + f''_(y y) times (y - y_0)^2)
$

#grid(
  columns: (3fr, 8fr),
  column-gutter: 0.5cm,
  [
    我们可以用二次型表示增量部分，有
    $
      X = mat(x - x_0; y - y_0)\
      A = mat(f''_(x x), f''_(x y); f''_(x y), f''_(y y))
    $

  ],

  [
    现在有 $Delta z = 1/2 X^T A X$，而我们在二次型探讨过，如果矩阵的顺序主子式都大于0，那么矩阵是正定的，那么
    + $det(A) > 0$且$f''_(x x) > 0$时，矩阵正定，此时增量为正，也就是说在$(x_0, y_0, f(x_0, y_0))$周围的值都比$f(x_0, y_0)$要高，#underline(stroke: red + 2pt)[此时取极小值]
    + $det(A) > 0$且$f''(x x) < 0$时，矩阵负定，取极大值
    + $det(A) = 0$时，无法判定
    + $det(A) < 0$时，无法判定
    
  ]
)
== 有条件极值

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    当函数$z=f(x,y)$有极值时，有
    $
      cases(
        f'_x (x, y) = 0,
        f'_y (x, y) = 0
      )
    $

  ],
  [
    在条件$phi(x, y) = 0$下，恒有
    $
      cases(
        phi'_x (x, y) = 0,
        phi'_y (x, y) = 0
      )
    $
  ]
)

现在我们构造函数 $F(x, y) = f(x, y) + lambda phi(x, y)$\
我们可以通过方程组确定极值点，有
$
  cases(
    f'_x (x, y) + lambda phi'_x (x, y) = 0,
    f'_y (x, y) + lambda phi'_y (x, y) = 0,
    phi(x, y) = 0
  )
$


但是我们无法判断 极值类型

= 曲面与法向量

#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,
  [
    #image("/images/image-21.png")
  ],

  [
    在三维空间中有曲面 $z=z(x, y)$，在某一点$(x_0, y_0, z(x_0, y_0))$上，有偏导数，
    + 在 $x O z$面上的切向量为
      $
        arrow(v z) = (1, 0, (partial z) / (partial x))
      $
    + 在 $y O z$面上的切向量为
      $
        arrow(v y) = (0, 1, (partial z) / (partial y))
      $

    如果对某点$(x_0, y_0, z(x_0, y_0))$做切平面，这个切平面的法向量为
    $
      arrow(n) = (a, b, -1)
    $
    有
    $
      cases(
        arrow(n) dot arrow(x) = 0,
        arrow(n) dot arrow(y) = 0
      )
    $

    现在有
    $
      arrow(n) = ((partial z) / (partial x), (partial z) / (partial y), -1)
    $
  ]
)