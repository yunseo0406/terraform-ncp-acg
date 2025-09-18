# ACG-1
module "acg_1" {
  source            = "./modules/acg_rule_picker"
  acg_no            = var.acg1_no
  rule_catalog      = local.rule_catalog
  selected_rule_ids = ["acg-1-1", "acg-1-2","acg-1-3","acg-1-4","acg-1-5","acg-1-6","acg-1-7", "out-tcp-all"] 
}