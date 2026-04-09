<div align="center">

![Architecture Preview](assets/preview.png)

![Repo Size](https://img.shields.io/github/repo-size/NeaByteLab/Sandbox-Guide?color=green) ![Total Files](https://img.shields.io/github/directory-file-count/NeaByteLab/Sandbox-Guide?color=orange) [![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

</div>

# Secure Sandbox Guide

Guide for building secure sandbox environments with gVisor, 9P, and JWT-based controls.

## Security Layers

| Layer          | Component                     | Protects Against                          |
| -------------- | ----------------------------- | ----------------------------------------- |
| **Runtime**    | gVisor (user-space kernel)    | Kernel exploits, container escapes        |
| **Filesystem** | 9P Protocol (isolated mounts) | Unauthorized file access, symlink attacks |
| **Network**    | Egress Proxy (JWT-controlled) | Data exfiltration, C2 callbacks           |
| **Resources**  | cgroups (limits)              | DoS, resource exhaustion                  |
| **Process**    | Linux Namespaces (isolation)  | Privilege escalation, lateral movement    |
| **Identity**   | JWT Authentication (ES256)    | Unauthorized access, replay attacks       |

## Quick Start

```bash
# Clone the repository
git clone https://github.com/NeaByteLab/Sandbox-Guide.git
cd Sandbox-Guide

# Install gVisor
chmod +x scripts/install-gvisor.sh
sudo ./scripts/install-gvisor.sh

# Run security tests
chmod +x scripts/security-tests.sh
./scripts/security-tests.sh
```

### macOS Users (Multipass)

gVisor requires Linux. Use [Multipass](https://canonical.com/multipass) to create an Ubuntu VM:

```bash
# Create and setup VM
multipass launch --name sandbox-test --cpus 2 --memory 4G --disk 20G
multipass mount $(pwd) sandbox-test:/home/ubuntu/sandbox-guide
multipass shell sandbox-test

# Inside VM - run the quick start
cd /home/ubuntu/sandbox-guide
bash scripts/quick-start.sh
```

## Documentation

For the full guide, see [docs/README.md](docs/README.md).

## Scripts

Quick access to automation scripts in [`scripts/`](scripts/):

| Script                                                 | Purpose                        |
| ------------------------------------------------------ | ------------------------------ |
| [`quick-start.sh`](scripts/quick-start.sh)             | Full setup automation          |
| [`install-gvisor.sh`](scripts/install-gvisor.sh)       | Install gVisor runtime         |
| [`security-tests.sh`](scripts/security-tests.sh)       | Run security validation suite  |
| [`envoy.yaml`](scripts/envoy.yaml)                     | Egress proxy configuration     |
| [`auth-service.py`](scripts/auth-service.py)           | JWT token generation service   |
| [`container-manager.py`](scripts/container-manager.py) | Container lifecycle management |

## Reference

- **[Envoy Proxy Docs](https://www.envoyproxy.io/docs/)** - HTTP proxy for JWT-based egress control
- **[gVisor Documentation](https://gvisor.dev/docs/)** - User-space kernel for container isolation
- **[Container Security Best Practices](https://kubernetes.io/docs/concepts/security/)** - Kubernetes security guidelines
- **[JWT Standards (RFC 8725)](https://tools.ietf.org/html/rfc8725)** - JWT implementation best practices

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE) for details.
