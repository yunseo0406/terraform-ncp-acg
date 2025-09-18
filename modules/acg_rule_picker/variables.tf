variable "acg_no" {
  description = "대상 ACG 번호(수기로 입력)"
  type        = string
}

# 규칙 카탈로그: 규칙 ID -> 규칙 정의
# direction: "inbound" | "outbound"
variable "rule_catalog" {
  description = "재사용 가능한 규칙 카탈로그(전역에서 주입)"
  type = map(object({
    direction   = string           # "inbound" or "outbound"
    protocol    = string           # "TCP" | "UDP" | "ICMP"
    # 둘 중 하나만 사용 (XOR)
    ip_block                         = optional(string)
    source_access_control_group_no   = optional(string)
    
    port_range  = optional(string) # TCP/UDP만 의미
    description = optional(string)
  }))
}

# 이 ACG에 적용할 규칙들의 ID 목록
variable "selected_rule_ids" {
  description = "rule_catalog의 키 중 선택할 규칙 ID 목록"
  type        = list(string)
  default     = []
}
