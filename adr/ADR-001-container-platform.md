# ADR-001: Container Platform Standards

## Status
Accepted

## Decision

Docker Compose is the standard deployment mechanism for all workloads.

## Standards

- Every service uses Docker Compose.
- Every service uses named volumes.
- Every service joins predefined Docker networks.
- Every service uses restart: unless-stopped.
- Secrets are never committed.
- Environment variables live inside .env.

## Rationale

Standardization simplifies deployment, troubleshooting and future GitOps migration.
