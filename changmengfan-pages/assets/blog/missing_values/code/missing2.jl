# This file was generated, do not modify it. # hide
using Statistics
amounts = [100.0, missing, 250.0, 180.0]
println("mean(amounts)          -> ", mean(amounts))
println("mean(skipmissing(amounts)) -> ", mean(skipmissing(amounts)))
println("coalesce(missing, 0.0) -> ", coalesce(missing, 0.0))
println("sum(coalesce.(amounts, 0.0)) -> ", sum(coalesce.(amounts, 0.0)))