#set document(title: "特征值和特征向量")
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

= 特征向量与特征值

在前面，我们用函数视角去看待矩阵与向量相乘

对于函数 $y = f(x)$，可以看作 函数$f$将 #underline(stroke: blue + 1pt)[输入的数字]$x$映射到了另一个数字上\
如果我们将 #underline(stroke: blue + 1pt)[向量作为输入] 放到函数中，有
$
  f("v(in)") = "v(out)"
$

并且，函数 $f$ 将一个向量映射到另一个向量，可以用 矩阵来完成操作，即
$
  A dot "v(in)" = "v(out)"
$


而在向量的映射过程中，有一种特殊的情况
#import "@preview/cetz:0.5.2": canvas,draw

#align(center)[
#canvas({
  import draw: *

  let arrow = (mark: (end: "stealth", fill: black))

  line((0, 0), (4,0), ..arrow)
  line((0, 0), (0, 4), ..arrow)

  line((0, 0), (2, 2), mark: (end: "stealth", fill: red), stroke: red)
  content((2, 2), "v(in)")

  line((0, 0), (3,3), mark: (end: "stealth", fill: blue), stroke: blue)
  content((3, 3), "v(out)")
})
]

在矩阵$A$的映射过程中，有$A "v(in)" = "v(out)"$，对于某些$"v(in)"$的映射，输出的变量与其在同一方向上，并带有长度缩放，即
$
  A dot "v(in)" = lambda "v(out)"
$

+ 此时我们称 $"v(in)"$ 为矩阵$A$的特征向量
+ 系数 $lambda$ 为该特征向量的特征值

= 相似矩阵

我们已经知道了矩阵就是个对向量的映射过程，让我们把视角先放到 标准正交基$E$下，有
$
  T dot "v(in)" = "v(out)"
$

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    在向量基为$"Base(1)"$ 的情况下，向量被映射为
    $
      "v(in)"' = "Base(1)" dot "v(in)" \
      "v(out)"' = "Base(1)" dot "v(out)"
    $

    假设有矩阵$A$，使得
    $
      A dot "Base(1)" dot "v(in)" = "Base(1)" dot "v(out)" "    a."
    $

  ],

  [
    在向量基为$"Base(2)"$ 的情况下，向量被映射为
    $
      "v(in)"' = "Base(2)" dot "v(in)" \
      "v(out)"' = "Base(2)" dot "v(out)"
    $

    假设有矩阵$B$，使得
    $
      B dot "Base(2)" dot "v(in)" = "Base(2)" dot "v(out)" "    b."
    $
  ]
)

#line()

按理来说，矩阵$A$与$B$是等价的，但他们不在同一向量基组下，我们换个 #highlight[相似] 的概念去表示他们的关系\
现在我们整理下形式，将$a$左乘 $"Base(1)"^(-1)$，有
$
  "Base(1)"^(-1) dot A dot "Base"(1) dot "v(in)" = "Base(1)"^(-1) dot "Base(1)" dot "v(in)" = "v(out)"
$
同样的，有
$
  "Base(2)"^(-1) dot B dot "Base"(2) dot "v(in)" = "Base(2)"^(-1) dot "Base(2)" dot "v(in)" = "v(out)"
$

现在有
$
  "Base(2)" dot "Base(1)"^(-1) dot A dot "Base(1)" dot "Base(2)"^(-1) = B
$
此时
$
  P = "Base(2)"^(-1) dot "Base(1)"
$

与书上关于相似矩阵的定义完全一致
$
  A ~ B -> P^(-1) A P = B
$

= 相似矩阵与对角化

我们已经知道了相似矩阵的定义，有
$
  A dot "Base(1)" dot "v(in)" = "Base(1)" dot "v(out)" \
  B dot "Base(2)" dot "v(in)" = "Base(2)" dot "v(out)"
$

如果 $"Base(2)"$ 是标准向量基，对于 $P^(-1)A P = B$，有
$
  P = "Base"(1) \
  A dot P = P dot B
$

我们知道，一个张成空间可以由 #underline[一组线性无关的向量] 来表示\

#grid(
  columns: (7fr, 3fr),
  column-gutter: 0.5cm,

  [
    对于矩阵$A(3times 3)$，有 #highlight[线性无关的特征向量] $v_1, v_2, v_3$，那么我们就用他们来表示 $"Base(1)"$，即
    $
      "Base(1)" = [v_1, v_2, v_3]
    $

    此时
    $
      A dot [v_1, v_2, v_3] = [v_1, v_2, v_3] dot B
    $

    我们完全可以用对角阵来表示相似的过程
    $
      A dot [v_1, v_2, v_3] = [v_1, v_2, v_3] dot mat(lambda_1, 0, 0; 0, lambda_2, 0; 0, 0, lambda_3)
    $
  ],

  [
    根据特征值和特征向量的结论，有
    $
      A dot v_1 = lambda_1 v_1\
      A dot v_2 = lambda_2 v_2\
      A dot v_3 = lambda_3 v_3
    $
  ]
)

即，我们将矩阵$A$进行了相似对角化

= 对角化的特殊情况 —— 实对称矩阵

在上面的相似对角化过程中，我们借助了矩阵$A$中 #highlight[线性无关]的特征向量，而在线性无关中，有一种特殊关系——垂直/正交\
那么问题来了，哪种矩阵的特征向量(不同特征值)是互相垂直的呢？——实对称矩阵

#line(length: 100%)

我们知道，一个矩阵的特征值和特征向量是 $A dot "v(in)" = "v(out)"$\

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    对于实对称矩阵$A$，有
    $
      A^T = A
    $

    其特征向量有
    $
      A dot v_1 = lambda_1 v_1\
      A dot v_2 = lambda_2 v_2
    $
  ],

  [
    我们对第一个式子左乘$v_2^T$，有
    $
      v_2^T dot A dot v_1 = v_2^T dot lambda_1 dot v_1\
      v_2^T dot A^T dot v_1 = v_2^T dot lambda_1 dot v_1\
      (A v_2)^T dot v_1 = lambda_1 v_2^T v_1\
      (lambda_2 v_2)^T v_1 = lambda_1 v_2^T v_1\
      lambda_2 v_2^T v_1 = lambda_1 v_2^T v_1
    $
  ]
)

如果要使两式相等，要么
+ $lambda_1 = lambda_2 = 0$，与假设情况不符
+ 那就只能是 $v_2^T dot v_1 = 0$，即 $v_1 perp v_2$

于是我们说，对于实对称矩阵，互不相同的特征值 对应的特征向量 两两正交
#line(length: 100%)

好的，我们已经知道为什么实对称矩阵的特征向量(不同特征值)是两两垂直的\
在上面关于 #underline[相似对角化]的推断中，我们已经有
$
  P = "Base(1)"^(-1) \
  "Base(1)" = [v_1, v_2, v_3]
$

而 $"Base(1)"$ 中的各个分量两两垂直，怎么看着这么像标准正交基呢？那我们就变换到标准正交基看看

#grid(
  columns: (7fr, 3fr),
  column-gutter: 0.5cm,

  [
    对于特征值和特征向量，依然有
    $
    A dot frac(v_1, "len"(v_1)) = lambda_1 frac(v_1, "len"(v_1))\
    A dot frac(v_2, "len"(v_2)) = lambda_2 frac(v_2, "len"(v_2))\
    A dot frac(v_3, "len"(v_3)) = lambda_3 frac(v_3, "len"(v_3))
    $


  ],

  [
    此时
    $
      P = [frac(v_1, "len"(v_1)), frac(v_2, "len"(v_2)), frac(v_3, "len"(v_3))]
    $
    
    并且我们发现
    $P^T P = E$，也就是说
    $
      P^T = P^(-1)
    $
  ]
)

此时，我们可以把 $P^(-1) A P = B$ 看作 $P^T A P = B$\
我们也可以用 正交矩阵$Q$ 来表示，有
$
Q^T A Q = B
$

= 补充：实对称矩阵一定可以相似对角化

注意到，对于一般矩阵的相似对角化，有
$
  P^(-1) A P = Lambda
$

此时，矩阵$P$必须可逆\
而对于实对称矩阵的相似对角化，有
$
  Q^T A Q = Lambda \
  A^T = A
$

在这里，不需要去求$Q^(-1)$，也就不需要考虑是否可逆\
完全可以认为，实对称矩阵一定能相似对角化，只需要满足
$
  Q^T Q = Q Q^T = E
$



