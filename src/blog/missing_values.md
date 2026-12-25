@def title = "missing 的三值逻辑：会计数据清洗的语法陷阱"
@def title_en = "missing and Three-Valued Logic"
@def date = "2026-12-25"
@def summary = "缺失值在比较与聚合中的传播规则，以及 coalesce / skipmissing 的正确用法。"
@def summary_en = "How missing propagates through comparisons and reductions, and how to use coalesce and skipmissing."
@def hascode = true

{{sechead "missing 的三值逻辑" 06 "Three-Valued Logic"}}

~~~
<p class="sec-sub" data-en="Missing values propagate by default; comparisons return missing rather than true or false.">缺失值会默认传播；比较运算返回 <code>missing</code> 而非 <code>true</code> / <code>false</code>。</p>
~~~

## 比较运算不会返回布尔值

```julia:./code/missing1
x = missing
println("x == 1   -> ", x == 1)
println("x > 0    -> ", x > 0)
println("isequal(x, missing) -> ", isequal(x, missing))
```
\output{./code/missing1}

## 聚合时的传播与跳过

```julia:./code/missing2
using Statistics
amounts = [100.0, missing, 250.0, 180.0]
println("mean(amounts)          -> ", mean(amounts))
println("mean(skipmissing(amounts)) -> ", mean(skipmissing(amounts)))
println("coalesce(missing, 0.0) -> ", coalesce(missing, 0.0))
println("sum(coalesce.(amounts, 0.0)) -> ", sum(coalesce.(amounts, 0.0)))
```
\output{./code/missing2}

> 清洗报表数据时，先明确「缺失代表无发生额」还是「尚未录入」：前者适合 `coalesce(..., 0.0)`，后者适合 `skipmissing`，避免把未知当成零。

~~~
<a class="back-link" href="/blog/" data-en="← Back to Julia Notes">← 返回 Julia 笔记</a>
~~~
