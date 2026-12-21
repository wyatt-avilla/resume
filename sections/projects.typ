#import "../utils.typ": project, section

#let projects() = section("Projects")[
  #project(
    [Circuit Breaker Labs CLI],
    "https://github.com/circuitbreakerlabs/cli",
    [January 2026 - January 2027],
    [Public Rust CLI for a FastAPI service with typed WebSocket auth, a Tokio async engine and provider trait, Ratatui UI, 79 tests, and cargo-dist releases for four targets.],
  )

  #project(
    [Type-Safe REST API with ESP32 Client Integration],
    "https://github.com/wyatt-avilla/hypha",
    [June 2025],
  )[
    Rust REST API with shared types between an Actix server and ESP32 firmware, packaged as a NixOS service.
  ]

  #project(
    [Open Source Contributor for Assembly Reverse Engineering],
    "https://github.com/search?q=repo%3Adoldecomp%2Fmelee++author%3Awyatt-avilla&type=pullrequests&ref=advsearch",
    [January 2024 - April 2024],
  )[
    Contributed 10 pull requests translating PowerPC assembly into C for #text(style: "italic")[Super Smash Bros. Melee],
    with byte-perfect binary validation in GitHub Actions and collaborative distributed code review.
  ]
]
