terraform {
  required_providers {
    ncloud = {
      source = "NaverCloudPlatform/ncloud"
    }
  }
  required_version = ">= 0.13"
}

provider "ncloud" {
  access_key  = var.access_key
  secret_key  = var.secret_key
  region      = "KR"
  support_vpc = true
}

# 전역 규칙 카탈로그: 여기서 7개든 20개든 미리 정의
locals {
  rule_catalog = {
    # --- Inbound 예시 ---
    "acg-1-1" = { direction = "inbound",  protocol = "TCP",  source_access_control_group_no = var.acg1_no, port_range = "6700",  description = "VPN 접속 PC" }
    "acg-1-2" = { direction = "inbound",  protocol = "TCP",  source_access_control_group_no = var.acg1_no, port_range = "13306",  description = "VPN 접속 PC" }
    "acg-1-3" = { direction = "inbound",  protocol = "TCP",  source_access_control_group_no = var.acg1_no, port_range = "15432", description = "VPN 접속 PC" }
    "acg-1-4" = { direction = "inbound",  protocol = "TCP",  ip_block = var.db_server_ip, port_range = "3306", description = "VPN 접속 PC" }
    "acg-1-5" = { direction = "inbound",  protocol = "TCP",  ip_block = var.db_server_ip, port_range = "5432", description = "VPN 접속 PC" }
    
    "acg-1-6" = { direction = "inbound",  protocol = "TCP",  ip_block = var.db_server_ip, port_range = "6700",  description = "접근제어 서버" }
    "acg-1-7" = { direction = "inbound",  protocol = "TCP",  ip_block = var.db_server_ip, port_range = "13306",  description = "접근제어 서버" }

    # --- Outbound 공통 세트 ---
    "out-tcp-all"  = { direction = "outbound", protocol = "TCP",  ip_block = "0.0.0.0/0", port_range = "1-65535", description = "All TCP out" }
    "out-udp-all"  = { direction = "outbound", protocol = "UDP",  ip_block = "0.0.0.0/0", port_range = "1-65535", description = "All UDP out" }
    "out-icmp-all" = { direction = "outbound", protocol = "ICMP", ip_block = "0.0.0.0/0",                         description = "All ICMP out" }
  }
}
