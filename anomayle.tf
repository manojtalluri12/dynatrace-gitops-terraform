# 1. Host Anomaly Detection (CPU Saturation + Connection Lost + Auto Memory)
resource "dynatrace_host_anomalies_v2" "manoj_host_anomalies" {
  scope = "environment"

  host {
    connection_lost_detection {
      enabled               = true
      on_graceful_shutdowns = "DONT_ALERT_ON_GRACEFUL_SHUTDOWN"
    }

    high_cpu_saturation_detection {
      enabled        = true
      detection_mode = "custom"
      custom_thresholds {
        cpu_saturation = 90
        event_thresholds {
          dealerting_evaluation_window = 30
          dealerting_samples           = 30
          violating_evaluation_window  = 30
          violating_samples            = 18
        }
      }
    }

    high_gc_activity_detection {
      enabled = false
    }

    high_memory_detection {
      enabled        = true
      detection_mode = "auto"
    }

    high_system_load_detection {
      enabled = false
    }

    out_of_memory_detection {
      enabled = false
    }

    out_of_threads_detection {
      enabled = false
    }
  }

  network {
    high_network_detection {
      enabled = false
    }

    network_dropped_packets_detection {
      enabled = false
    }

    network_errors_detection {
      enabled = false
    }

    network_high_retransmission_detection {
      enabled = false
    }

    network_tcp_problems_detection {
      enabled = false
    }
  }
}

# 2. Disk Low-Space Anomaly Detection Rule (Environment-wide)
resource "dynatrace_disk_anomaly_rules" "manoj_low_disk_space" {
  name              = "Low-Disk-Space-GitOps"
  enabled           = true
  metric            = "LOW_DISK_SPACE"
  threshold_percent = 10

  disk_name_filter {
    operator = "CONTAINS"
    value    = "/"
  }

  sample_limit {
    samples           = 5
    violating_samples = 3
  }
}
