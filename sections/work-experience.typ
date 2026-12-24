#import "../spacing.typ": multiline-leading, tight-line-gap
#import "../utils.typ": row, section

#let bullet-list(items) = {
  set par(leading: multiline-leading, justify: false)
  for item in items {
    grid(
      columns: (0.7em, 1fr),
      column-gutter: 0.18em,
      align(top)[•], item,
    )
    v(tight-line-gap)
  }
}

#let job(title, dates, company, items) = {
  row(text(size: 8.9pt, weight: "bold")[#title], dates)
  v(tight-line-gap)
  text(style: "italic")[#company]
  v(tight-line-gap)
  bullet-list(items)
  v(0em)
}

#let work-experience() = section("Work Experience")[
  #job(
    [Software Engineer Intern],
    [August 2026 - Present],
    [Heron Power Electronics],
    (
      [Core developer of the Manufacturing Execution System (MES) that traces, tests, and orchestrates production of Solid-State Transformers (SSTs), tying together component traceability, quality data, and inventory across PLCs and edge devices on the factory floor],
      [Brought Kafka to production on AWS MSK: authored the provisioning spec and Terraform, caught a missing IAM permission before rollout, built transactional-outbox publishing of production events with full unit traceability, and wrote an IAM-scoped consumer service],
      [Brought MQTT online on the factory floor, enabling PLCs to talk to the MES API for the first time via a Go service on factory edge devices, with transport-agnostic endpoints that return identical responses over MQTT and HTTPS],
      [Rearchitected factory edge-device connections into a dedicated WebSocket gateway, separating them from the web app so it can redeploy and scale independently],
      [Stood up a new Go demand-planning service with SSO, a read-only database role, Terraform, deployment automation, and an end-to-end test suite; ported a Lambda job to retire three hand-maintained AWS deploy pieces],
      [Cut a production page load from 10 s to under 1 s by tracing it to missing Postgres planner statistics (31 s to 0.85 s on a 1.1M-row load test); sharded integration tests in CI from 1 hr+ to under 20 min and fixed five root causes of flaky runs],
      [Diagnosed and fixed production incidents from CloudWatch logs, including rejected end-of-line test results and silent purchase-order data loss],
      [Extended the team's Claude Code skills and commands for PR artifacts, AWS incident investigation, and production health checks],
      [Provided hands-on support to operators from the factory floor, explaining MES errors in real time and coordinating fixes across production, engineering, and software teams],
      [Led design reviews and requirements sessions with controls, quality, and manufacturing engineers, translating factory-floor needs into MES features],
    ),
  )

  #job(
    [Member of Technical Staff],
    [October 2025 - January 2027],
    [Circuit Breaker Labs],
    (
      [Built the FastAPI evaluation platform for AI-safety red-teaming, owning typed REST and WebSocket APIs for LLM evaluation workflows],
      [Designed versioned WebSocket protocols with progress notifications and close-code error mapping, sharing API-key authentication and monthly quotas across REST and WebSocket handlers],
      [Built the public Rust `cbl` CLI for the platform, with async WebSocket orchestration and cross-platform release automation (see Projects)],
      [Implemented provider observability across OpenAI, OpenRouter, and client-hosted models (prompts, tokens, errors, costs) and designed the Postgres schemas with async SQLAlchemy, Alembic, schema-drift checks, and ephemeral Neon test branches],
      [Evolved hosting from NixOS to containerized GCP Cloud Run and Neon after cutting the Nix build from 17GB to 1GB and 5+ hours to under a minute; provisioned it with Terraform/OpenTofu and keyless GitHub Actions auth via OIDC Workload Identity Federation with least-privilege service identities],
      [Built guarded delivery pipelines (immutable commit-tagged images, pre-deploy Alembic jobs, live smoke tests) and established CI/CD and supply-chain security with Hadolint, zizmor, and scheduled Trivy and dependency audits],
      [Refactored evaluation to errors-as-values for per-test-case failures and diagnosed production-only hangs from HTTP timeouts and resource leaks],
    ),
  )

  #job(
    [Software Engineer Intern],
    [May 2026 - August 2026],
    [Principal Financial Group],
    (
      [Extended TypeScript Helm chart-sync automation into a general transformation subsystem that parsed upstream charts, rendered templates, and patched every container definition to drop `CAP_SYS_ADMIN`],
      [Iteratively deployed transformed charts and triaged live Kyverno reports, bringing all 51 development Kubernetes resources into compliance],
      [Automated Jira ticket creation and cross-linking for every generated pull request, closing a manual release-tracking gap],
      [Owned AWS infrastructure (CDK: API Gateway, Lambda, Bedrock, DynamoDB) and CI checks for a five-person finalist intern hackathon team's context-aware prompt-refinement VS Code extension],
      [Deployed CDK-managed SNS alerting for production CloudFront errors, migrated two CDK apps to the enterprise pipeline, and fixed a repo merge-strategy misconfiguration that was breaking deployments],
    ),
  )

  #job(
    [Backend Developer Intern],
    [September 2024 - December 2024],
    [Lillup],
    (
      [Prototyped a stateless FastAPI backend integrating LangChain with a self-hosted Llama model, designing approximately 10 tools with typed JSON parsing for multi-turn interaction with structured user-profile data],
      [Extended Markdown parsing with markdown-it-py and regex, and established GitHub Actions quality gates with pytest, Mypy, and Ruff for a proof-of-concept delivered to company leadership],
    ),
  )
]
