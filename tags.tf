resource "dynatrace_ingest_enrichment_config" "arun" {
  type         = "CUSTOM"
  value_source = "arun"
  target       = "primary_tags.role"
  condition    = "isNotNull(os.arc)"
}
