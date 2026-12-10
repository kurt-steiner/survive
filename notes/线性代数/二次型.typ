#set document(title: "二次型")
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

#image("/images/二次型.png")

= 介绍

对于二次多项式 $f(x, y, z) = x^2 + y^2 + z^2 + 2x y + 2y z + 2x z$，我们使
$
  X = [x, y, z]^T
$

并用 #highlight[实对称矩阵]$A$ 来表示系数，有
$
  A = mat(1, 1, 1; 1, 1, 1; 1, 1, 1)
$
此时
$
  f(x, y, z) = X^T A X
$

同样的，对于一般的二次多项式，随便给出系数，有 $f(x_1, x_2, x_3) = a_1 x_1^2 + a_2 x_2^2 + a_3 x_3^2 + a_4 x_1 x_2 + 2 a_5 x_2 x_3$\
我们依然可以用 #highlight[实对称矩阵] 来表示系数，在这种情况下有
$
  X = [x_1, x_2, x_3]^T\
  A = mat(
    a_1, 1/2 a_4, 0;
    1/2 a_4, a_2, a_5;
    0, a_5, a_3
  )
$

于是，我们称$X^T A X$ 为二次型

= 二次型的形式

== 合同形式

我们已经有了二次型的一般形式 $f(X) = X^T A X$\
如果对$X$进行 *可逆变化*，有 $X = P Y$，代入其中，有
$
  f(Y) = (P Y)^T A (P Y) -> Y^T (P^T A P) Y
$

使 $P^T A P = B$，有
$
  f(Y) = Y^T B Y 
$

既然多项式有两种不同形式的表达，对于其系数矩阵$A, B$，我们用"合同"来描述他们的关系
$
  A tilde.eq B -> P^T A P = B
$

== 标准化形式/对角形式

#grid(
  columns: (7fr, 3fr),
  column-gutter: 0.5cm,

  [
    我们已经知道，矩阵$A$是 #highlight[实对称矩阵]，而实对称矩阵是一定能进行相似对角化的，有
    $
      Q^T A Q = Lambda
    $
  ],

  [
    在合同中，
    $
      X^T A X = Y^T (P^T A P) Y\
      X = P Y
    $
  ]
)

我们将 $X = Q Y$，从而有
$
  X^T A X = Y^T (Q^T A Q) Y = Y^T Lambda Y
$


这个时候，我们用 $Y = Q X$ 和对角矩阵 $Lambda$ 来表示原来的二次型，这种对角形式也称之为 *标准化二次型*\
如果将对角矩阵进行单位化，其形式称之为 *规范化二次型*

== 合同的判定

我们已经知道合同的形式为 $P^T A P = B$，我们可以通过$P$来判断是否合同，但是$P$如何计算呢？其实很难，那我们该如何判定 $A tilde.eq B$ 呢？\
我们知道，$A$和$B$都是 #highlight[实对称矩阵]，而 #underline(stroke: red + 1pt)[实对称矩阵一定能够对角化]\

对于实对称矩阵 $A, B$，有
+ $Q_1^T A Q_1 = Lambda(A)$，即$A tilde.eq Lambda(A)$
+ $Q_2^T B Q_2 = Lambda(B)$，即$B tilde.eq Lambda(B)$
+ 而 $A tilde.eq B$，合同具有传递性，有 $Lambda(A) tilde.eq Lambda(B)$


经过对角化后，有
$
  A -> Lambda(A) = "diag"(lambda_a(1), lambda_a(2), dots, lambda_a(n))\
  B -> Lambda(B) = "diag"(lambda_b(1), lambda_b(2), dots, lambda_b(n))\
$

#underline(stroke: blue + 2pt)[再对其进行单位化后，其中元素只有$0, 1, -1$，接下来我们只需要一一对照，看看是否匹配，即可判定$A,B$是否合同]

如果$0,1,-1$的顺序不一样呢，是否还能判定合同？——其实也可以\
我们找一个置换矩阵$M$，有
$
M^T (P^T Lambda(A) P) M = Lambda(B)
$
+ 对 矩阵左乘$M^T$表示进行 行变化，
+ 对 矩阵右乘$M$表示进行 列变化

本来是有 $P^T Lambda(A) P = B$，现在不管$0,1,-1$在什么位置，都可以经过置换矩阵进行行列变化，从而得到最终形式

至此，我们得出结论——判定合同，需要比较$Lambda(A)$ 和 $Lambda(B)$ 的

+ 正惯性系数(特征值为正的个数)是否相等，并且
+ 负惯性系数(特征值为负的个数)是否相等

= 正定与正定的判定

我们引入二次型时，用的是多项式的例子，有
$
  f(X) = X^T A X
$

如果对于输入的向量(不包括零向量)都有 $f(X) > 0$，那么我们说这个二次型是 #highlight[正定的]\
那么我们该如何判定二次型正定呢？\
对于一个实对称矩阵$A(3times 3)$，对角化后，并规范化后，有
$
  a, b, c in (0, 1, -1)\
  Lambda(A) = mat(a, 0, 0; 0, b, 0; 0, 0, c)
$

现在我们用 $X^T Lambda(A) X$ 来讨论

== 视角1: 多项式展开

#grid(
  columns: (3fr, 3fr, 3fr),

  column-gutter: 0.2cm,

  [
    如果我们将一个二次型展开，有
    $
      f(X) = x_1^2 + x_2^2 + x_3^2
    $

    结果肯定是大于0,是正定二次型，#underline(stroke: blue + 1pt)[其中特征值全都大于0]
  ],

  [
    如果展开是
    $
      f(X) = x_1^2 + x_2^2 - x_3^2  
    $

    不一定大于0 ，因此不能判定正定，#underline(stroke: blue + 1pt)[其中特征值有负数]

  ],

  [
    如果展开是
    $
      f(X) = x_1^2 + x_2^2
    $

    我们发现，在 $X = [0, 0, x_3]$ 的情况下，任意$x_3$的取值，二次型的结果都是0,与定义不符，#underline(stroke: blue + 1pt)[其中特征值有0]
  ]
)

#underline(stroke: red + 1pt)[于是我们说，当矩阵$A$的特征向量都为正数时，二次型正定]

== 视角2: 合同

我们说过很多遍，实对称矩阵一定可以进行相似对角化\
在上面我们还推导出，正定需要矩阵$A$的特征值都为正数，经过对角化，$Lambda(A)$中的元素全是正数，规范化后可以得到标准向量基组$E$\
此时我们发现 $A tilde.eq E$

#underline(stroke: red + 1pt)[于是我们说，$A tilde.eq E$ 时可以判断二次型正定]

更进一步的，根据合同的定义，有
$
  P^T A P = E
$

经过变化，有
$
  A = (P^T)^(-1) E P^(-1)
$

令 $D = P^(-1)$，此时
$
  A = D^T D
$

#underline(stroke: red + 1pt)[于是我们说，有可逆矩阵$D$，使得 $A = D^T D$ 时，二次型正定]

== 视角3: 顺序主子式

有实对称矩阵 $M(2times 2)$为
$
  mat(A, B; B, C)
$

其二次型为
$
  f(x, y) = A x^2 + C y^2 + 2B x y
$

将其配方，得到
$
  A(x + frac(B, A) y)^2 + (C - frac(B^2, A) y^2)
$

已经有
$
  cases(
    (x + frac(B, A) y)^2 >= 0,
    y^2 >= 0
  )
$


要使其正定，需要
$
  cases(
    A > 0,
    C - B^2 / A = (A C - B^2) / A > 0
  )
$

既然 $A > 0$，那么只需要 $A C - B^2 > 0$ 即可，并且我们发现，$A, C - B^2 / A$ 都是矩阵$M$的顺序主子式\
#underline(stroke: red + 1pt)[于是我们说，当实对称矩阵的顺序主子式都大于0时，可以判断二次型是正定的]