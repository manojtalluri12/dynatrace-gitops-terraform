resource "dynatrace_host_anomalies_v2" "manoj_host_anomalies" {
  scope = "environment"

  host {
    high_cpu_saturation {
      enabled        = true
      detection_mode = "custom"
      custom_thresholds {
        cpu_saturation = 90
        event_thresholds {
          dealerting_samples = 5
          samples            = 5
          violating_samples  = 3
        }
      }
    }

    high_memory_detection {
      enabled = false
    }

    connection_lost_detection {
      enabled = true
    }

    high_gc_activity {
      enabled = false
    }

    high_system_load {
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
