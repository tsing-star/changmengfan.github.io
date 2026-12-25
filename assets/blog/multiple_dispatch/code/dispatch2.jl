# This file was generated, do not modify it. # hide
struct UnitsOfProduction <: DepreciationMethod end
depreciation(a::Asset{UnitsOfProduction}; units = 1_000, total = 10_000) =
    (a.cost - a.salvage) * units / total

a = Asset("机器", 100_000.0, 10_000.0, 5, UnitsOfProduction())
println("按产量折旧 = ", depreciation(a; units = 1_200))