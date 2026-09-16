#set document(title: "B树的限制")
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


= B树有关 度 和 关键字数 的限制

#image("/images/BTree.drawio.png")

在一个 *度为4,最大关键字数量为3* 的B树中，当我们给B树中插入第4个关键字时，此时需要对B树进行分裂\
我们以节点2为界，往左边分出1个节点，往右边分出2个节点

#line(length: 100%, stroke: black.transparentize(80%))

#image("/images/btree-第 1 页 的副本.drawio.png")

而在一个 *度为5,最大关键字数量为4* 的B树中，当我们给B树中插入第5个关键字时，此时需要对B树进行分裂\
我们以节点3为界，往左分出2个节点，往右分出2个节点

#line(length: 100%, stroke: black.transparentize(80%))

还记得书上写的那个限制吗，

+ 如果B树的度为$m$，那么其最大关键字数量为$m-1$
+ 除根节点外，其他节点的最小关键字数量是 $[m/2] - 1$，最小子树数量为 $[m/2]$

其中$[m/2]$表示对$m/2$进行向上取整

其实这压根就不用记，我们已经在上面的两个例子中推导出来了

+ 情况一: max(keys) = 2n, count(keys) = 2n + 1 \
  此时最大关键字数是偶数，当需要分裂节点时，左边分$n$个，右边分$n$个，中间1个
+ 情况二: max(keys) = 2n-1, count(keys) = 2n\
  此时最大关键字数是奇数，当需要分裂节点时，左边分$n-1$个，右边分$n$个，中间1个

在第二种情况中去最小数量$n-1$，符合 $[(2n)/2] - 1$的情况