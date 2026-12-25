# This file was generated, do not modify it. # hide
ledger = [(item = "A", amount = 120), (item = "B", amount = 80), (item = "C", amount = 200)]
totals = [row.amount * 1.13 for row in ledger]
println("含税金额 = ", round.(totals; digits = 2))
println("合计 = ", round(sum(totals); digits = 2))