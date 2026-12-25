@def title = "Julia 类型系统与数组入门"
@def title_en = "Types and Arrays in Julia"
@def date = "2026-12-20"
@def summary = "从具体类型、抽象类型到数组推导式，用最小例子建立 Julia 的类型直觉。"
@def summary_en = "Concrete vs. abstract types and array comprehensions in a few minimal examples."
@def hascode = true

{{sechead "类型与数组" 06 "Types & Arrays"}}

~~~
<p class="sec-sub" data-en="A short practical introduction to Julia's type hierarchy and array operations.">用最短的例子建立 Julia 的类型与数组直觉。</p>
~~~

## 具体类型决定性能与分派

```julia:./code/types
println(typeof(42), " <: Real ? ", Int <: Real)
println(typeof(3.14), " <: AbstractFloat ? ", Float64 <: AbstractFloat)
println("supertype(Int) = ", supertype(Int))
```
\output{./code/types}

## 数组推导式

```julia:./code/arrays
ledger = [(item = "A", amount = 120), (item = "B", amount = 80), (item = "C", amount = 200)]
totals = [row.amount * 1.13 for row in ledger]
println("含税金额 = ", round.(totals; digits = 2))
println("合计 = ", round(sum(totals); digits = 2))
```
\output{./code/arrays}

~~~
<a class="back-link" href="/blog/" data-en="← Back to Julia Notes">← 返回 Julia 笔记</a>
~~~
