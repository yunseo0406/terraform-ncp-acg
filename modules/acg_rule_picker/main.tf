terraform {
  required_providers {
    ncloud = {
      source = "NaverCloudPlatform/ncloud"
    }
  }
  required_version = ">= 0.13"
}

locals {
  selected_rules = [
    for rid in var.selected_rule_ids : var.rule_catalog[rid]
  ]

  selected_inbound = [
    for r in local.selected_rules : r
    if lower(r.direction) == "inbound"
  ]

  selected_outbound = [
    for r in local.selected_rules : r
    if lower(r.direction) == "outbound"
  ]
}

resource "ncloud_access_control_group_rule" "this" {
  access_control_group_no = var.acg_no

  # Inbound
  dynamic "inbound" {
    for_each = local.selected_inbound
    content {
      protocol    = inbound.value.protocol
      ip_block                       = try(inbound.value.ip_block, null)
      source_access_control_group_no = try(inbound.value.source_access_control_group_no, null)
      port_range  = try(inbound.value.port_range, null)
      description = try(inbound.value.description, null)
    }
  }

  # Outbound
  dynamic "outbound" {
    for_each = local.selected_outbound
    content {
      protocol    = outbound.value.protocol
      ip_block    = outbound.value.ip_block
      port_range  = try(outbound.value.port_range, null)
      description = try(outbound.value.description, null)
    }
  }
}
