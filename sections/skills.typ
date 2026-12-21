#import "../utils.typ": italic-title-hanging-row, section

#let skills() = section("Skills")[
  #italic-title-hanging-row(
    [Programming Languages],
    [Python, Rust, Go, TypeScript, SQL, C, C++, Nix, Shell],
  )
  #italic-title-hanging-row(
    [Backend & Data],
    [FastAPI, REST, WebSockets, Kafka, MQTT, PostgreSQL, MariaDB, MongoDB, SQLAlchemy, Alembic, Tokio, Redis],
  )
  #italic-title-hanging-row(
    [Cloud & Platform],
    [GCP (Cloud Run), AWS (MSK, CDK, Lambda), Terraform/OpenTofu, Kubernetes, Helm, Kyverno, Neon, NixOS, Docker],
  )
  #italic-title-hanging-row(
    [Tooling & Systems],
    [GitHub Actions, CI/CD, Ansible, Linux, systemd, nginx, Prometheus, Concurrency, Networking],
  )
]
