# 2. Disk Low-Space Anomaly Detector (Gen3 Disk Edge Anomaly Detector)
resource "dynatrace_disk_edge_anomaly_detectors" "manoj_low_disk_space" {
  enabled           = true
  policy_name       = "Low-Disk-Space-GitOps"
  scope             = "environment"
  operating_system  = ["LINUX", "WINDOWS"]
  disk_name_filters = ["$eq(/)"]

  alerts {
    alert {
      trigger           = "AVAILABLE_DISK_SPACE_PERCENT_BELOW"
      threshold_percent = 10
      sample_count_thresholds {
        dealerting_evaluation_window = 30
        dealerting_samples           = 24
        violating_evaluation_window  = 30
        violating_samples            = 18
      }
    }
  }
}
