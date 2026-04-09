<div align="center">

![Architecture Preview](../assets/preview.png)

![Repo Size](https://img.shields.io/github/repo-size/NeaByteLab/Sandbox-Guide?color=green) ![Total Files](https://img.shields.io/github/directory-file-count/NeaByteLab/Sandbox-Guide?color=orange) [![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

</div>

This guide shows how to build secure sandboxes that keep untrusted code isolated. It's for engineers who run user-submitted code and need to protect their servers from attacks. You'll learn to stop containers from breaking out, stealing files, or using more resources than allowed.

## Table of Contents

1. **[Architecture Overview](01-architecture.md)** - Security layers and component mapping
   - [Layered Security Model](01-architecture.md#layered-security-model) - 7-layer defense architecture
   - [Core Principles](01-architecture.md#core-principles) - Security-first design principles
2. **[Layer 1: Container Runtime](02-layer-1-container-runtime.md)** - gVisor installation and configuration
   - [Why Use gVisor?](02-layer-1-container-runtime.md#why-use-gvisor) - User-space kernel benefits
   - [Comparing Container Runtimes](02-layer-1-container-runtime.md#comparing-container-runtimes) - Docker vs gVisor vs Kata
   - [Installation and Configuration](02-layer-1-container-runtime.md#installation-and-configuration) - Setup guide for Docker and Containerd
   - [Security Flags](02-layer-1-container-runtime.md#security-flags) - Platform and isolation options
   - [Verification](02-layer-1-container-runtime.md#verification) - Testing gVisor installation
   - [Common Mistakes to Avoid](02-layer-1-container-runtime.md#common-mistakes-to-avoid) - Insecure vs secure configurations
3. **[Layer 2: Filesystem Isolation](03-layer-2-filesystem-isolation.md)** - 9P protocol and secure mounting
   - [Configuration Examples](03-layer-2-filesystem-isolation.md#configuration-example) - Mount flags and security options
   - [About the 9P Protocol](03-layer-2-filesystem-isolation.md#about-the-9p-protocol) - Distributed filesystem protocol
   - [Setup Guide](03-layer-2-filesystem-isolation.md#setup-guide) - diod server and Kubernetes setup
   - [Directory Layout](03-layer-2-filesystem-isolation.md#directory-layout) - Host filesystem structure
   - [Preventing Symlink Attacks](03-layer-2-filesystem-isolation.md#preventing-symlink-attacks) - Path traversal protection
   - [Example Mount Script](03-layer-2-filesystem-isolation.md#example-mount-script) - Automated volume mounting
4. **[Layer 3: Network Security](04-layer-3-network-security.md)** - JWT-based egress proxy with host whitelist
   - [Architecture](04-layer-3-network-security.md#architecture) - Envoy proxy with host validation
   - [Implementation Steps](04-layer-3-network-security.md#implementation-steps) - Proxy deployment and token generation
   - [Allowed Hosts](04-layer-3-network-security.md#allowed-hosts) - Package managers and API whitelist
   - [Testing Network Isolation](04-layer-3-network-security.md#testing-network-isolation) - Verify blocked and allowed traffic
5. **[Layer 4: Resource Limits](05-layer-4-resource-limits.md)** - cgroups configuration and monitoring
   - [Configuration Examples](05-layer-4-resource-limits.md#configuration-example) - Process API flags
   - [Cgroups Versions](05-layer-4-resource-limits.md#cgroups-versions) - v1 and v2 setup instructions
   - [Resource Monitoring](05-layer-4-resource-limits.md#resource-monitoring) - CPU, memory, and PID tracking
   - [Resource Limits by Use Case](05-layer-4-resource-limits.md#resource-limits-by-use-case) - Code execution, AI, web browser profiles
   - [OOM Configuration](05-layer-4-resource-limits.md#oom-configuration) - Out-of-memory protection
   - [Testing Resource Limits](05-layer-4-resource-limits.md#testing-resource-limits) - Stress testing and validation
6. **[Layer 5: Process Isolation](06-layer-5-process-isolation.md)** - Namespaces and seccomp profiles
   - [Namespace Setup](06-layer-5-process-isolation.md#namespace-setup) - Linux namespaces used
   - [Implementation Steps](06-layer-5-process-isolation.md#implementation-steps) - Docker and Kubernetes configuration
   - [Process API](06-layer-5-process-isolation.md#process-api) - Secure process execution manager
   - [Seccomp Configuration](06-layer-5-process-isolation.md#seccomp-configuration) - Syscall filtering profile
7. **[Layer 6: Authentication and Authorization](07-layer-6-authentication.md)** - JWT token management
   - [JWT Authentication](07-layer-6-authentication.md#jwt-authentication) - ES256 key generation and validation
   - [Container Management](07-layer-6-authentication.md#container-management) - Docker lifecycle management
   - [Session Store](07-layer-6-authentication.md#session-store) - Redis-based session tracking
8. **[Security Checklist](08-security-checklist.md)** - Pre-deployment verification steps
9. **[Example Configurations](09-example-configurations.md)** - Docker Compose and Kubernetes manifests
   - [Docker Compose Setup](09-example-configurations.md#docker-compose-setup) - Production multi-service stack
   - [Kubernetes Deployment](09-example-configurations.md#kubernetes-deployment) - RuntimeClass and NetworkPolicy
10. **[Testing and Validation](10-testing-validation.md)** - Security test suite and monitoring
    - [Security Tests](10-testing-validation.md#security-tests) - Automated security test script
    - [Penetration Testing](10-testing-validation.md#penetration-testing) - Attack scenarios and validation
    - [Grafana Dashboard](10-testing-validation.md#grafana-dashboard) - Monitoring and metrics
    - [Compliance Checklist](10-testing-validation.md#compliance-checklist) - HIPAA and regulatory compliance
11. **[Recommendations](11-recommendations.md)** - Best practices and incident response
    - [Security Recommendations](11-recommendations.md#security-recommendations) - Do's and Don'ts
    - [Incident Response](11-recommendations.md#incident-response) - Detection and response procedures
    - [Maintenance](11-recommendations.md#maintenance) - Daily, weekly, monthly schedules
12. **[Conclusion](12-conclusion.md)** - Summary and resources

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](../LICENSE) for details.
