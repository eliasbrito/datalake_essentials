#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "created_budgets" {
  description = "Resumo com os nomes oficiais e ARNs de todos os orçamentos criados na camada 701"
  value = {
    for key, mod in module.budgets : key => {
      name = mod.budget_name
      arn  = mod.budget_arn
    }
  }
}