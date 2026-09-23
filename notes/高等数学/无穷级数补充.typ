#set document(title: "无穷级数补充")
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

= 数学家的视角 —— 泰勒级数

用我的话来说，泰勒级数就是在某一点 对函数进行拟合，并且是以多项式的形式

#grid(
  columns: (7fr, 3fr),
  column-gutter: 0.5cm,
  
  [
    对于函数$f(x)$，我们用多项式进行描述，有
    $
      f(x) ~ a_0 + a_1 x + a_2 x^2 + dots + a_n x^n + o(x^n)
    $

    我们如果在$x=0$处进行拟合，将$x=0$代入，有
    $
      f(0) = a_0
    $

    再是更细节的拟合，将两边求道，有
    $
      f'(0) = a_1 + 2 a_2 x = a_1
    $
    于是 $a_2 = frac(f''(0), 2)$

    依次类推，得到
    $
      a_n = frac(f^((n))(0), n!)
    $
    
    如果需要在$x=x_0$处进行拟合，有
    $
      f(x) = f(x_0) + sum_(i=1)^(n) frac(f^((n))(x_0), n!) (x - x_0)^n + o(x-x_0)^n
    $
  ],

  [
    #v(4em)
    #image("/images/image-18.png")
  ],

)

= 工程师的视角 —— 傅里叶级数

傅里叶级数来自于法国数学家 傅里叶 的一次整活，也是用来拟合函数的，不过是用来拟合周期函数的(当然了，你也可以把函数看作周期函数)

我们已经知道在泰勒级数中，对函数$f(x)$在$x=0$处进行拟合，也就是将$f(x)0$展开为$x$的幂级数有如下形式
$
  f(x) = f(0) + f^((1))(0) x + (f^((2))(0))/2! x^2 + dots + frac(f^((n))(0), n!) x^n + o(x^n)
$

其中用到了

+ 常数项
+ 用来拟合的项数(这里是多项式，每一项都有不同的阶)


类似的，傅里叶级数用到了

+ 常数项
+ 用来拟合的项数(这里是周期函数，每一项都有不同的周期)

考虑到最简单的周期函数是 $sin(x), cos(x)$，于是，我们这样描述傅里叶级数
$
  f(x) = c + sum_(n=1)^(+infinity) a_n cos(n x) + sum_(n=1)^(+infinity) b_n sin(n x)
$

并且，我们假设

+ 函数周期是$2pi$，并在$(-pi, pi)$上是一个周期
+ 函数在$(-pi, pi)$上可以积分

接下来我们尝试算出这些系数

== 系数求解

=== 常数项系数

对函数在$(-pi, pi)$上进行积分，有
$
  integral_(-pi)^(pi) f(x) dif x = integral_(-pi)^(pi) c dif x + sum_(n=1)^(+infinity) a_n integral_(-pi)^(pi) cos(n x) dif x + sum_(n=1)^(+infinity) b_n integral_(-pi)^(pi) sin(n x) dif x
$

而 $integral_(-pi)^(pi) cos(n x) dif x = integral_(-pi)^(pi) sin(n x) dif x = 0$，于是
$
  c = frac(1, 2pi) integral_(-pi)^(pi) f(x) dif x
$

=== 周期系数

对函数两边乘上$cos(k x), k in "integer"$后进行积分，有
$
  integral_(-pi)^(pi) f(x) cos(k x) dif x = c integral_(pi)^(pi) dif x + sum_(n=1)^(infinity) a_n integral_(-pi)^(pi) cos(n x) times cos(k x) dif x + sum_(n=1)^(+infinity) b_n integral_(-pi)^(pi) b_n sin(n x) dif x
$

而
$
  &integral_(-pi)^(pi) cos(n x) times cos(k x) dif x = cases(0 ", " k != n, pi ", " k = n)&\
  &integral_(-pi)^(pi) sin(n x) times cos(k x) dif x = 0&\
  &integral_(-pi)^(pi) cos(k x) dif x = 0&
$

取$k=n$，有
$
  integral_(-pi)^(pi) f(x) cos(n x) dif x = a_n pi
$

得到
$
  a_n = 1 / pi  times integral_(-pi)^(pi) f(x) cos(n x) dif x
$

如法炮制，有
$
  b_n = 1 / pi times integral_(-pi)^(pi) f(x) sin(n x) dif x
$

#line(stroke: black.transparentize(80%), length: 100%)

就此，我们可以整理得到
$
  f(x) = c + sum_(n=1)^(+infinity) a_n cos(n x) + sum_(n=1)^(+infinity) b_n sin(n x)  
$

其中
$
  &c = 1 / 2pi times integral_(-pi)^(pi) f(x) cos(n x) dif x&\
  &a_n = 1 / pi  times integral_(-pi)^(pi) f(x) cos(n x) dif x&\
  &b_n = 1 / pi times integral_(-pi)^(pi) f(x) sin(n x) dif x&
$

观察到，$c = a_0 / 2$，也可以写成
$
  f(x) = a_0 / 2 + sum_(n=1)^(+infinity) a_n cos(n x) + sum_(n=1)^(+infinity) b_n sin(n x)  
$

== 收敛性

说是收敛性，不如说是 *数据工程* 中对缺失值的处理
#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,
  [
    #v(6em)
    #image("/images/image-19.png")
  ],

  [
    如果周期函数$f(x)$的一个周期在$(-pi, pi)$上，并且$x= plus.minus pi$是间断点，我们该如何获得$f(pi)$和$f(-pi)$呢\
    好在傅里叶级数是专注于工程上，没有数学那样强迫症，可以人为的去填充缺失值\
    由狄利克雷规定
    + 当$x$为连续点时，有 $f(x) = f(x)$
    + 当$x$为间断点时，有
      $
        f(x) = frac(f(x^-) + f(x^+), 2)
      $

    + 特别的，当$x$是间断点，并处于周期边界时，在本例中有
      $
        f(pi) = f(-pi) = frac(f(-pi^+) + f(pi^-), 2)
        
      $
  ]
)
= 泰勒级数补充 —— 拉格朗日余项

我们注意到一些题目的解析中，对$f(x)$在$x=x_0$处进行拟合有些许不同，他们是这样进行拟合的
$
  f(x) = f(x_0) + f'(x_0) (x - x_0) + f''(x_0) (x - x_0)^2 + f^((3))(epsilon) (x - x_0)^3, epsilon in (0, x)
$

这个形式不是很明朗，#underline(stroke: blue + 1pt)[我们从一阶导数开始拟合]

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    在$epsilon in (x_0, x)$时，由拉格朗日中值定理得到
    $
      frac(f(x) - f(x_0), x - x_0) = f'(epsilon)
    $
  ],

  [
    整理，得到
    $
      f(x) = f(x_0) + f'(epsilon) (x - x_0)
    $
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))

看着有些眉目了，#underline(stroke: blue + 1pt)[再用二阶导数进行拟合呢?]\
#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    如果用二阶导数进行拟合，在这种情况下，应该是
    $
      f(x) = f(x_0) + f'(x_0)(x - x_0) + frac(f''(epsilon) , 2) (x - x_0)^2
    $
  ],

  [
    整理，得到
    $
      frac(f(x) - f(x_0) - f'(x_0) (x - x_0), (x - x_0)^2) = frac(f''(epsilon), 2)
    $
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))
#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    根据柯西中值定理，有
    $
      frac(F(b) - F(a), G(b) - G(a)) = frac(F'(epsilon), G'(epsilon))
    $
  ],

  [
    设
    $
    F(x) = f(x) - f(x_0) - f'(x_0) (x - x_0)\
    G(x) = (x - x_0)^2
    
    $
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))
#grid(
  columns: (6fr, 4fr),
  column-gutter: 1cm,
  [
    于是，有
    $
      &frac(F(x) - F(x_0), G(x) - G(x_0)) = frac(F'(sigma), G'(sigma)), sigma in (x_0, x)&\
      &(F'(sigma)) / (G'(sigma)) = frac(f'(sigma) - f'(x_0), 2(sigma - x_0))& ("这里又可以来一次中值定理")\
      &frac(f'(sigma) - f'(x_0), sigma - x_0) = f''(epsilon), epsilon in (x_0, sigma)&
    $

  ],

  [
    刚好能推出来
    $
      f(x) = f(x_0) + f'(x_0)(x - x_0) + frac(f''(epsilon) , 2) (x - x_0)^2        
    $

    更高阶的形式能力有限，暂时不推导了
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))

现在我们能得出结论，如果$f(x)$有$n+1$阶导数，那么我们可以在$x=x_0$处用$n+1$阶导数进行拟合，有
$
  f(x) = f(x_0) + frac(f^((1))(x_0), 1) (x - x_0) + frac(f^((2))(x_0), 2!) (x - x_0)^2 + dots + frac(f^((n))(x_0), n!) (x - x_0)^n + frac(f^((n+1))(epsilon), (n+1)!) (x - x_0)^(n+1)\
  epsilon in (x_0, x)
$



