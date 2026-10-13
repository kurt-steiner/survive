#set document(title: "补丁")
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

#import "@preview/cetz:0.5.2": canvas,draw

= 向量正交化

#grid(
  columns: (3fr, 7fr),
  column-gutter: 2cm,
  [
    #v(6em)
    #canvas({
      import draw: *;

      let arrow_style = (mark: (end: "stealth", fill: black))
      let origin = (0, 0);

      line(origin, (3, 3), ..arrow_style)
      line(origin, (4, 0), ..arrow_style)
      arc(origin, anchor: "origin", start: 0deg, stop: 45deg, radius: 0.5)
      content((0.8, 0.4), $theta$)

      content((4.5, 0), $arrow(v_1)$)
      content((3.3, 3.3), $arrow(v_2)$)

      line((3, 3), (3, 0), stroke: (paint: blue, dash: "dashed"))
      line(origin, (3, 0), stroke: blue + 2pt, mark: (end: "stealth"))
      content((3, -0.3), $arrow(i)$)

      line(origin, (0, 3), stroke: blue + 2pt, mark: (end: "stealth"))
      line((0, 3), (3, 3), stroke: (paint: blue, dash: "dashed"))

      content((-0.3, 3), $arrow(j)$)
    })

  ],

  [
    现在有两个向量$arrow(v_1), arrow(v_2)$，我们想要把$arrow(v_2)$分解成两部分，即\
    $arrow(v_2) = arrow(a) + arrow(b) = |arrow(a)| arrow(i) + |arrow(b)| arrow(j)$，其中，
    + $arrow(i)$ 是与$arrow(v_1)$ *平行*的单位向量
    + $arrow(j)$ 是与$arrow(v_1)$ *垂直*的单位向量

    对于向量 $arrow(a)$ 有
    $
      |arrow(a)| = |arrow(v_2)| cos (theta)
    $
    
    对于单位向量 $arrow(i)$ 有
    $
      arrow(i) = frac(arrow(v_1), |arrow(v_1)|)
    $

    于是有
    $
      &arrow(a) = |arrow(a)| arrow(i) = |arrow(v_2)| cos(theta) times frac(arrow(v_1), |arrow(v_1)|)&\
      &arrow(b) = arrow(v_2) - arrow(a)&
    $
  ]
)

#line(stroke: black.transparentize(80%), length: 100%)

上面的图中，$cos(theta) > 0$，即两个向量之间是锐角，如果是钝角呢？

#grid(
  columns: (3fr, 7fr),
  column-gutter: 0.5cm,

  [

    #canvas({
      import draw: *;

      let arrow_style = (mark: (end: "stealth", fill: black))
      let origin = (0, 0);

      line(origin, (-2, 2), ..arrow_style)
      line(origin, (3, 0), ..arrow_style)
      arc(origin, anchor: "origin", start: 0deg, stop: 135deg, radius: 0.5)
      content((0.5, 0.5), $theta$)

      content((3.2, 0), $arrow(v_1)$)
      content((-2.2, 2.2), $arrow(v_2)$)
    })

  ],

  [
    其实运算逻辑也是一样的，不需要特别加一个绝对值\
    假设$arrow(v_1) = (1, 0), arrow(v_2) = (-1, 1)$，现在
    $
      &cos(theta) = frac(-1, sqrt(2) dot 1)& \
      &|arrow(v_2)| cos(theta) = -1 ("注意这里") &\
      &arrow(v_2) - |arrow(v_2) cos(theta)| dot frac(arrow(v_1), |arrow(v_1)|) = (-1, 0)&
    $

    我们观察到 $|arrow(v_2)| cos(theta) < 0$，如果特意为其添加绝对值使其为 正数，最终得到的结果不能与$arrow(v_1)$正交
  ]
)

= 特征向量的确定

#grid(
  columns: (3fr, 7fr),
  column-gutter: 0.5cm,

  [
    $
      A = mat(1, 2, 3; 2, 4, 6; 3, 6, 9)\
      r(A) = 1\

      cases(
        lambda_1 = 0,
        lambda_2 = 0,
        lambda_3 = 14
      )
    $
  ],

  [
    对于矩阵$A$，其特征值有两个0，要计算特征向量，有
    $
      &A arrow(v) = lambda arrow(v)&\
      &arrow(v) = (x, y, z)^T&
    $

    现在有 $x + 2y + 3z = 0$\
    由于$r(A) = 1$，自由变量是$y, z$，分别设
    $
      (y, z) = cases( (1, 0), (0, 1))
    $

    代入到原式中，有
    $
      mat(x; y; z) = k_1 mat(-3;0;1) + k_2 mat(-2; 1; 0)
    $


  ]
)

= 分块矩阵的秩 判定

我们知道，对于一个普通矩阵的秩进行判定，可以先将其进行 #highlight[行列初等变化]，形成一种阶梯形式的矩阵来判断秩序\
在进行行列初等变化时，有
$
  mat(a_1, a_2; a_3, a_3) ->^(r(2) += r(1)) mat(a_1, a_2; a_3 + a_1, a_3 + a_2)
$

#line(stroke: 1pt + black.transparentize(80%), length: 100%)
而对于分块矩阵，比如说

$
  M = mat(0, B; A, A B)
$
要对其进行行列初等变化，需要通过矩阵:
+ 对矩阵$A$进行 #highlight[行变化]时，可以对$A$左乘一个矩阵——$P A$
+ 对矩阵$A$进行 #highlight[列变化]时，可以对$A$右乘一个矩阵——$A P$

如果对分块矩阵进行 #highlight[行变化]，有
$
  mat(0, B; A, A B) arrow.r^(r(2) - A r(1)) mat(0, B; A, 0)
$
并且不能进行右乘矩阵(列变化专属)

同样的，如果对分块矩阵进行 #highlight[列变化]，有
$
  mat(0, B; A, A B) ->^(c(2) - c(1) B) mat(0, B; A, 0)
$
