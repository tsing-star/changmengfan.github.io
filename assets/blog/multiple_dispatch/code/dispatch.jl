# This file was generated, do not modify it. # hide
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