resource "dynatrace_ingest_enrichment_config" "sev" {
  type         = "CUSTOM"
  value_source = "sev"
  target       = "primary_tags.role"
  condition    = "isNotNull(os.arc)"
}
