#set document(title: "Cache")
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



#image("/images/Cache.png")

#outline()

#pagebreak()

= 介绍

我们已经知道 *cache* 是位于 CPU 与 主存之间的部件，用作对主存数据的映射，从而加快CPU对主存的访问

既然是映射，就有几个问题需要我们回答
+ 如何将主存地址映射到cache中？(读问题)
+ 既然有映射，用作映射的存储空间已经满了怎么办？(替换策略)
+ 既然内存中的数据被映射到cache中，cache中的数据被修改时，如何同步到内存上(写问题)


#line(length: 100%, stroke: black.transparentize(80%))
在讨论之前，我们先确定内存地址的表示

#grid(
  columns: (3fr, 7fr),
  column-gutter: 1cm,

  [
    #image("/images/cache-第 4 页.drawio.png")
  ],

  [
    内存由#highlight[内存块]组成，那么内存地址(物理层面)可以由
    + 内存块号
    + 块内偏移
    组成

    有人会有疑问，在虚拟分页系统中是用
    + 虚拟页号
    + 页内偏移
    表示内存地址，为什么和这不一样呢？

    因为我们在这里讨论的是硬件层面的地址，而虚拟分页系统是由操作系统实现的，并且cache对操作系统来说是透明的(即不可见)
  ]
)


= cache 用作读/映射内存地址到cache上

== 全相联映射

```rust
fn map_address(address: Address) -> &CacheLine
```

在全相联映射中，地址会被映射到 *任意一个cache行号*，即cache行索引，这也是最简单，最容易想到的一种方法

#grid(
  columns: (4fr, 6fr),
  column-gutter: 1cm,

  [
    如果从软件的视角来看，我们将一个64位原始地址 序列化 成 `Address` 结构，有

    #v(6em)
    此时cache行中的结构为
    #v(11em)
    cache 结构为
  ],

  [

    #box(stroke: blue + 2pt, inset: 4pt)[
      ```rust
      struct Address {
          index_memory_block: usize,    // 内存块号
          offset_in_block: usize        // 块内偏移
      }

      impl Address {
          fn from(raw_address: u64) -> Self
      }
      ```
    ]

    #box(stroke: blue + 2pt, inset: 4pt)[
      ```rust
      struct CacheLine {
          metadata: CacheLineMetadata, // cache行的一系列 tag，这里把内存地址相关的单独提了出来
          index_memory_block: usize,   // 记录的内存块号
          data_block: DataBlock        // 数据区
      }

      struct CacheLineMetadata {
          is_dirty: bool,             // 脏位
          is_valid: bool              // 有效位
      }
      ```
    ]

    #box(stroke: blue + 2pt, inset: 4pt)[
      ```rust
      struct Cache {
          lines: [CacheLine; CACHE_LINE_NUMBER]   // Cache 行，固定长度
      }
      ```
    ]
  ]
)

在查找cache时，会逐一比较cache行中的 内存块号与*Address*中的内存块号是否匹配

```rust
impl Cache {
    fn find(&self, raw_address: u64) -> Option<&CacheLine> {
        let address = Address::from(raw_address);
        self.lines.iter().find(|line| {
          line.index_memory_block == address.index_memory_block
        })
    }
}
```
  
== 直接映射

```rust
fn map_address(address: Address) -> &CacheLine;
```

全相联映射可以将主存地址映射到任一cache行中，而直接映射是通过特殊规则进行映射，这里采用的是 *取余数* 操作

假设cache有4行，内存块号从0-15的映射是
$
  "address" "mod" 4
$

有
#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,
  [
    #table(
      columns: 2,
      table.header[内存块号][映射cache行],

      ..for value in range(0, 15, inclusive: true) {
        ([#value], [#calc.rem(value, 4)])
      }
    )
  ],

  [
    我们发现，这个映射是一个周期性循环，这也间接的将所有内存行分为了多个组，
    #image("/images/image-12.png")
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    现在表示一个内存地址，可以通过
    + 内存组号
    + 组内内存块号 或 cache行号
    + 内存块内偏移

    改动*Address*的代码，有
    ```rust
    struct Address {
        index_memory_group: usize, // 内存组号
        index_memory_block: usize, // 组内内存块号, alias cache行号
        offset_in_block: usize     // 块内偏移
    }
    ```
  ],
  [
    在进行地址匹配时，需要
    + 比较 cache行 的*行号* 与 `Address` 的组内内存块号，如果匹配，记作 `line`，其类型为 `CacheLine`
    + 比较 `line` 对应的 *内存组号* 是否与 `Address` 中的内存组号相同

    我们更改cache行结构，有

    ```rust
    struct CacheLine {
        metadata: CacheLineMetadata, 
        index_memory_group: usize,    // 内存组号
        index_cache_line: usize,      // cache行号
        data_block: DataBlock
    }
    ```
  ]
)

#line(length: 100%, stroke: black.transparentize(80%))
并且在进行匹配时，我们注意到 cache 的结构为

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,
  [
    ```rust
    struct Cache {
        lines: [CacheLine; CACHE_LINE_NUMBER]
    }
    ```

  ],

  [
    其中cache的行号完全可以由数组索引来表示    
  ]
)

#v(2em)

那么完全可以去掉 `index_cache_line` 这个字段，有新的结构为

```rust
struct CacheLine {
    metadata: CacheLineMetadata, 
    index_memory_group: usize,    // 内存组号
    data_block: DataBlock
}
```

在进行内存地址匹配时，有

```rust
impl Cache {
    fn find(&self, raw_address: u64) -> Option<&CacheLine> {
        let address = Address::from(raw_address);

        // 找到cache中cache行号 == address 组内内存偏移/cache行号
        let cache_line = &self.lines[address.index_memory_block];

        // 比较 cache行的内存组号 == address 内存组号
        if cache_line.index_memory_group == address.index_memory_group {
            Some(cache_line)
        } else {
            None
        }
    }
}
```

== 组相联映射

```rust
fn map_address(address: Address) -> &CacheGroup
```

组相联可以看作对 直接映射 和 全相联映射 做了改进\
在直接映射中，我们是将 内存地址 映射到 #highlight[cache行]
而在组相联映射中，我们是将 内存地址 映射到 #highlight[cache组]———也就是说，我们对cache进行了分组

举个例子，如果我用将两个cache行合并为一组，那我们称其为 *二路组相联* 映射，并有
#image("/images/image-13.png")

#grid(
  columns: (5fr, 5fr),
  column-gutter: 0.5cm,

  [
    在直接映射中，我们是这样序列化地址的
    + 内存组号
    + 组内内存块号 —— 等效于 cache 行号
    + 块内偏移

    在与`Address`进行地址匹配时，我们需要
    + 找到对应cache行 `line`
    + 比较 `line` 与 `Address`的内存组号
  ],

  [
    而在组相联映射中，我们是同样是这样序列化地址的
    + 内存组号
    + 组内内存块号 —— #underline(stroke: blue + 1pt)[但这里等效于 cache 组号]
    + 块内偏移

    在与`Address`进行地址匹配时，我们需要
    + 找到对应cache组 `group`
    + 遍历`group`中的行 `line`，比较`line`的内存组号与`Address`的内存组号
  ]
)

我们这样描述`cache`结构和匹配过程

```rust
struct Cache {
    number_in_group: usize, // 多少路组相联
    lines: [CacheLine; CACHE_LINE_NUMBER]
}
```

```rust
impl Cache {
    fn find(&self, raw_address: u64) -> Option<&CacheLine> {
        let address = Address::from(raw_address);
        // 找到对应cache组
        let index_cache_group = address.index_memory_block;
        let index_cache_line = index_cache_group * self.number_in_group;

        // 遍历这个 cache组中的 cache行
        for offset in 0..=self.number_in_group-1 {
            let cache_line = &self.lines[index_cache_line + offset];
            // 匹配 cache 行的内存组号 与 address的内存组号
            if cache_line.index_memory_group == address.index_memory_group {
              return Some(cache_line);
            }
        }

        return None;
    }
}
```

= 替换策略

上面我们讨论了如何将主存地址 映射到 cache中，但是我们发现一个问题，如果cache容量已经不够用了，这个时候该怎么办？\
我们知道cache容量优先，可以将暂时用不到的映射记录替换掉\
我们提供这几种替换策略，有
+ 先进先出 FIFO
+ 记录式替换(我起的名字)
  + LFU，Last-Frequency-Usage，看各cache行的使用频率，将使用频率最低的替换
  + LRU，Last-Recent-Usage，看各cache行最近是否有被用过，最近没使用的替换掉，感觉有点拗口，下面会详细介绍
+ 随机替换，就跟随机找个程序员祭天是一样的

这4中策略对 组相联和全相联都能使用，但是对直接映射作用不大，因为其映射位置是固定的
#line(length: 100%, stroke: black.transparentize(80%))

再是记录式替换的两种策略，需要一个计数字段`counter`来实现，在硬件中需要占据cache行的一部分用作技术
+ LFU 中，一行cache命中时，`counter += 1`，表示命中频率增加;替换时将 `counter` 最小的换出
+ LRU 中，一行cache命中时，`counter = 0`，其他行的 `counter += 1`，表示没有使用的次数增加;替换时将 `counter` 最大的换出

两种方法表面看着 差不多，只是处理方式是镜像的，但是性能大相径庭

== LFU 与 LRU 对比

以LFU为例，我们打开了微信运行了很久，根据LFU的规则，与微信相关的cache行计数字段增加到1000\
现在我们退出微信，打开了另一个应用，其相关cache行计数是0 ，可是LFU会将计数最小的进行换出，也就是说——刚创建的cache行被替换掉了，并且在下一次重新载入时，依然因为计数为0被替换

相同的场景不会出现在LRU中，与微信相关的cache行计数被修改为0\
现在退出微信，打开另一个应用，其相关cache行计数是0；由于没有访问，微信相关cache行计数逐渐增大，LRU将计数最大的cache行替换

= cache用作写

程序在运行的时候，#underline(stroke: red + 2pt)[其运行数据(内存中)会先载入cache，再进行修改]\
但是我们还有cache替换策略，也就是说，程序数据相关的内存可能没有被载入到cache中，此时有对数据修改有两种情况
+ cache命中
+ cache未命中

== cache 命中

我们已经知道了
+ 程序的#highlight[数据]是存储在内存中的
+ CPU 要对数据进行修改，得先将#highlight[数据]载入cache

此时我们有两种策略

+ 全写法——同时写入cache和内存
+ 写回法——只写入cache，并在cache行替换时，写入到内存中

对写回法还可以进一步改进，如果cache行中的数据没有被修改，那么可以不用写入到内存中\
要实现这一点，需要添加一位 *脏位* 记录

== cache 未命中

考虑到时间局部性，一个内存块可能会被多次访问，因此将其载入cache中会极大提高访问效率\
但时间局部性也可能不明显\

因此我们给出两种方案

+ 写分配法——将要写入的内存载入cache中，并修改cache
+ 非写分配法——直接将数据写入内存，没有将相关内存载入到cache中

= 补充: cache行结构再讨论

== cache行结构 与 内存地址

在我们的推导中，cache 可以看作一个映射的集合，用#highlight[`Map<address, Data>`]来描述\
也就是 *内存地址 -> 内存块(用作数据存储)*

#grid(
  columns: (4fr, 6fr),
  column-gutter: 0.5cm,
  [
    为了完成映射功能，cache行中存储了
    + 表示内存地址 的字段
    + 内存块
    + 一些元数据
  ],

  [
    而在内存地址的表示中，使用了
    + 内存块号
    + 内存块内偏移
  ]
)
#v(1em)
在实际情况中，尤其是一些题目中，是这样描述内存结构的
+ tag
+ cache 组索引
+ 块内偏移

怎么跟我们的不一样？其实是等效的

+ 在CPU看来，内存地址只有 *内存块号 + 块内偏移*
+ 涉及到cache缓冲(以组相联映射为例)，会将地址#highlight[看作] *Tag + Index + 块内偏移*

我们在上面提及过，可以通过取模运算 将内存地址映射到cache行/组索引\
实际上，压根就不需要取模运算，只需要内存中的*Index*位就能找到cache组

#line(length: 100%, stroke: black.transparentize(80%))
我们来举个例子，在一个内存块大小64Byte，主存地址32位的系统中，对于地址\
$0b 1010, 1100, 1110, 0011, 0101, 1000, 0100, 0000$

按照我们的推导
+ 内存块号(26): $0b 1010, 1100, 1110, 0011, 0101, 1000, 01$
+ 块内偏移(6): $0b 00, 0000$

按照实际的推导(512个cache行，8路组相联，64个cache组)
+ tag(20): $0b 1010, 1100, 1110, 0011, 0101$
+ index(6): $0b 1000, 01$
+ 块内偏移(6): $0b 00, 0000$

并对内存块号(26)用64取模，得到cache组索引为$33$，而index(6)十进制也是$33$

更严谨的推导受限于能力，我们暂时不能给出，我们只要知道这两种形式的地址表示是#highlight[等效]的即可

== 有效位

在做题的时候，一直不明白cache行中为什么需要一个 *有效位*，我们给出的cache结构是

```rust
struct Cache {
    lines: [CacheLine; CACHE_LINE_NUMBER]   // Cache 行，固定长度
}
```

问题来了，`lines` 的长度是固定的，我们该如何知道cache是否已满容量？\
实际上，在软件层面，我们应该把cache结构写成

```rust
struct Cache {
    lines: [Option<CacheLine>; CACHE_LINE_NUMBER]
}
```

其中cache行的有效位表示此行是否有效，被占用

== 脏位

上面我们提到过 —— #quote[对写回法还可以进一步改进，如果cache行中的数据没有被修改，那么可以不用写入到内存中；要实现这一点，需要添加一位 *脏位* 记录]
