@def title = "多重分派在会计场景的应用"
@def title_en = "Multiple Dispatch in Accounting"
@def date = "2026-12-25"
@def summary = "用折旧方法与会计估计两个例子，看 Julia 如何按类型组合选择方法。"
@def summary_en = "Two examples — depreciation and accounting estimates — showing how Julia selects methods by types."
@def hascode = true

{{sechead "多重分派" 06 "Multiple Dispatch"}}

~~~
<p class="sec-sub" data-en="How Julia dispatches on the concrete types of all arguments, not just the first one.">Julia 依据所有参数的具体类型选择实现，而不只看第一个参数。</p>
~~~

## 问题：同一件事，不同规则

在会计里，**折旧方法**与**资产类别**常常共同决定计算规则。用面向对象语言往往要把逻辑塞进某个类；而在 Julia 中，可以把「方法」与「类型」正交组合。

```julia:./code/dispatch
abstract type DepreciationMethod end
struct StraightLine <: DepreciationMethod end
struct DecliningBalance <: DepreciationMethod end

struct Asset{T<:DepreciationMethod}
    name::String
    cost::Float64
    salvage::Float64
    life::Int
    method::T
end

depreciation(a::Asset{StraightLine}) = (a.cost - a.salvage) / a.life
depreciation(a::Asset{DecliningBalance}; rate = 0.2) = a.cost * rate

machine = Asset("设备", 100_000.0, 10_000.0, 5, StraightLine())
vehicle  = Asset("车辆",  80_000.0,  8_000.0, 4, DecliningBalance())

println(machine.name, " 年折旧 = ", depreciation(machine))
println(vehicle.name,  " 首年折旧 = ", depreciation(vehicle))
```
\output{./code/dispatch}

## 为什么有用

新增一种折旧方法时，不需要修改已有类型：

```julia:./code/dispatch2
struct UnitsOfProduction <: DepreciationMethod end
depreciation(a::Asset{UnitsOfProduction}; units = 1_000, total = 10_000) =
    (a.cost - a.salvage) * units / total

a = Asset("机器", 100_000.0, 10_000.0, 5, UnitsOfProduction())
println("按产量折旧 = ", depreciation(a; units = 1_200))
```
\output{./code/dispatch2}

~~~
<a class="back-link" href="/blog/" data-en="← Back to Julia Notes">← 返回 Julia 笔记</a>
~~~
