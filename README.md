# taiga

[![Version: 1.0.0](https://img.shields.io/badge/Version-1.0.0-informational?style=flat-square)](https://img.shields.io/badge/Version-1.0.0-informational?style=flat-square) [![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)](https://img.shields.io/badge/Type-application-informational?style=flat-square) [![AppVersion: 6.9.0](https://img.shields.io/badge/AppVersion-6.9.0-informational?style=flat-square)](https://img.shields.io/badge/AppVersion-6.9.0-informational?style=flat-square)

A Helm chart for deploying Taiga on Kubernetes using **official images only** (no Bitnami dependencies).

This chart deploys Taiga with its backend, frontend, events, async worker, protected media server, PostgreSQL, and RabbitMQ all in a single chart. Unlike other charts that rely on Bitnami subcharts, this implementation uses official Docker images for PostgreSQL (`postgres:15-alpine`) and RabbitMQ (`rabbitmq:3.12-alpine`) to ensure minimal dependencies and full control.

**Homepage:** [https://www.taiga.io/](https://www.taiga.io/)

## Features

- **Production-ready**: Designed for production use with proper probes, resources, and persistence.
- **Official images**: Uses only official Taiga, PostgreSQL, and RabbitMQ images.
- **No external dependencies**: Everything is included in this single chart.
- **TLS support**: Integrates with cert-manager for automatic TLS certificates.
- **Nginx Ingress**: Configured for ingress-nginx with WebSocket support.

## Installation

### Prerequisites

- Kubernetes 1.19+
- Helm 3
- Ingress-nginx controller
- cert-manager (for TLS)

### Quick Start

```bash
# Add the repo (if applicable) or install directly
helm install taiga .

# Or with custom values
helm install taiga . -f my-values.yaml
```

### Configuration

**Important**: Sensitive values (passwords, secrets) are commented out in `values.yaml`. You MUST override them in your custom `values.yaml` file to avoid security issues.

The following table lists the configurable parameters of the Taiga chart and their default values.

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| taiga.url | string | `"https://taiga.example.com"` | Taiga URL |
| taiga.websocketsUrl | string | `"wss://taiga.example.com/events"` | Taiga WebSockets URL |
| taiga.secretKey | string | `"change-me-in-production"` | Secret key for cryptographic signing |
| taiga.publicRegister | bool | `true` | Enable user registration |
| taiga.telemetry | bool | `false` | Enable telemetry |
| taiga.admin.username | string | `"admin"` | Admin username |
| taiga.admin.password | string | `"admin123"` | Admin password |
| taiga.admin.email | string | `"admin@example.com"` | Admin email |
| taiga.auth.publicRegisterEnabled | bool | `true` | Enable user registration |
| taiga.auth.defaultLoginEnabled | bool | `true` | Enable default login |
| taiga.auth.useForwardedHost | bool | `true` | Use forwarded host |
| taiga.auth.oidc.enabled | bool | `false` | Enable OIDC authentication |
| taiga.auth.oidc.issuer | string | `""` | OIDC issuer URL |
| taiga.auth.oidc.clientId | string | `""` | OIDC client ID |
| taiga.auth.oidc.clientSecret | string | `""` | OIDC client secret |
| taiga.auth.oidc.scopes | string | `"openid profile email"` | OIDC scopes |
| taiga.auth.oidc.endpoints.authorization | string | `""` | OIDC authorization endpoint |
| taiga.auth.oidc.endpoints.token | string | `""` | OIDC token endpoint |
| taiga.auth.oidc.endpoints.userinfo | string | `""` | OIDC userinfo endpoint |
| taiga.auth.oidc.endpoints.jwks | string | `""` | OIDC JWKS endpoint |
| taiga.auth.oidc.claims.authData | string | `"sub"` | OIDC auth data claim |
| taiga.auth.oidc.claims.email | string | `"email"` | OIDC email claim |
| taiga.auth.oidc.claims.fullName | string | `"name"` | OIDC full name claim |
| taiga.auth.oidc.claims.userName | string | `"preferred_username"` | OIDC username claim |
| taiga.auth.oidc.name | string | `"OIDC"` | OIDC provider name |
| taiga.auth.oidc.logo | string | `"logo.gif"` | OIDC provider logo |
| taiga.auth.oidc.authKey | string | `"oidc"` | OIDC auth key |
| taiga.auth.oidc.sluggifyUserName | bool | `false` | Sluggify username |
| taiga.email.enabled | bool | `false` | Enable email |
| taiga.email.host | string | `"smtp.example.com"` | SMTP host |
| taiga.email.port | int | `587` | SMTP port |
| taiga.email.useTls | bool | `true` | Use TLS for SMTP |
| taiga.email.user | string | `"noreply@example.com"` | SMTP user |
| taiga.email.password | string | `"email-password"` | SMTP password |
| taiga.email.defaultFrom | string | `"noreply@example.com"` | Default from email |
| back.image.repository | string | `"taigaio/taiga-back"` | Backend image repository |
| back.image.tag | string | `"6.9.0"` | Backend image tag |
| back.image.pullPolicy | string | `"IfNotPresent"` | Backend image pull policy |
| back.replicas | int | `2` | Number of backend replicas |
| back.resources.requests.cpu | string | `"250m"` | Backend CPU requests |
| back.resources.requests.memory | string | `"512Mi"` | Backend memory requests |
| back.resources.limits.cpu | string | `"1"` | Backend CPU limits |
| back.resources.limits.memory | string | `"1Gi"` | Backend memory limits |
| back.media.storageClass | string | `""` | Storage class for media PVC |
| back.media.size | string | `"10Gi"` | Size of media PVC |
| front.image.repository | string | `"taigaio/taiga-front"` | Frontend image repository |
| front.image.tag | string | `"6.9.0"` | Frontend image tag |
| front.image.pullPolicy | string | `"IfNotPresent"` | Frontend image pull policy |
| front.replicas | int | `2` | Number of frontend replicas |
| front.resources.requests.cpu | string | `"50m"` | Frontend CPU requests |
| front.resources.requests.memory | string | `"64Mi"` | Frontend memory requests |
| front.resources.limits.cpu | string | `"200m"` | Frontend CPU limits |
| front.resources.limits.memory | string | `"128Mi"` | Frontend memory limits |
| events.image.repository | string | `"taigaio/taiga-events"` | Events image repository |
| events.image.tag | string | `"6.9.0"` | Events image tag |
| events.image.pullPolicy | string | `"IfNotPresent"` | Events image pull policy |
| events.replicas | int | `1` | Number of events replicas |
| events.resources.requests.cpu | string | `"50m"` | Events CPU requests |
| events.resources.requests.memory | string | `"64Mi"` | Events memory requests |
| events.resources.limits.cpu | string | `"200m"` | Events CPU limits |
| events.resources.limits.memory | string | `"128Mi"` | Events memory limits |
| async.image.repository | string | `"taigaio/taiga-back"` | Async image repository |
| async.image.tag | string | `"6.9.0"` | Async image tag |
| async.image.pullPolicy | string | `"IfNotPresent"` | Async image pull policy |
| async.replicas | int | `1` | Number of async replicas |
| async.resources.requests.cpu | string | `"250m"` | Async CPU requests |
| async.resources.requests.memory | string | `"512Mi"` | Async memory requests |
| async.resources.limits.cpu | string | `"1"` | Async CPU limits |
| async.resources.limits.memory | string | `"1Gi"` | Async memory limits |
| protected.image.repository | string | `"taigaio/taiga-protected"` | Protected image repository |
| protected.image.tag | string | `"6.7.0"` | Protected image tag |
| protected.image.pullPolicy | string | `"IfNotPresent"` | Protected image pull policy |
| protected.replicas | int | `1` | Number of protected replicas |
| protected.resources.requests.cpu | string | `"50m"` | Protected CPU requests |
| protected.resources.requests.memory | string | `"64Mi"` | Protected memory requests |
| protected.resources.limits.cpu | string | `"200m"` | Protected CPU limits |
| protected.resources.limits.memory | string | `"128Mi"` | Protected memory limits |
| postgresql.image.repository | string | `"postgres"` | PostgreSQL image repository |
| postgresql.image.tag | string | `"15-alpine"` | PostgreSQL image tag |
| postgresql.image.pullPolicy | string | `"IfNotPresent"` | PostgreSQL image pull policy |
| postgresql.user | string | `"taiga"` | PostgreSQL user |
| postgresql.password | string | `"taiga123"` | PostgreSQL password |
| postgresql.database | string | `"taiga"` | PostgreSQL database |
| postgresql.resources.requests.cpu | string | `"250m"` | PostgreSQL CPU requests |
| postgresql.resources.requests.memory | string | `"256Mi"` | PostgreSQL memory requests |
| postgresql.resources.limits.cpu | string | `"1"` | PostgreSQL CPU limits |
| postgresql.resources.limits.memory | string | `"1Gi"` | PostgreSQL memory limits |
| postgresql.persistence.storageClass | string | `""` | PostgreSQL storage class |
| postgresql.persistence.size | string | `"20Gi"` | PostgreSQL PVC size |
| rabbitmq.image.repository | string | `"rabbitmq"` | RabbitMQ image repository |
| rabbitmq.image.tag | string | `"3.12-alpine"` | RabbitMQ image tag |
| rabbitmq.image.pullPolicy | string | `"IfNotPresent"` | RabbitMQ image pull policy |
| rabbitmq.user | string | `"taiga"` | RabbitMQ user |
| rabbitmq.password | string | `"taiga123"` | RabbitMQ password |
| rabbitmq.vhost | string | `"/"` | RabbitMQ vhost |
| rabbitmq.erlangCookie | string | `"random-cookie"` | RabbitMQ Erlang cookie |
| rabbitmq.resources.requests.cpu | string | `"100m"` | RabbitMQ CPU requests |
| rabbitmq.resources.requests.memory | string | `"128Mi"` | RabbitMQ memory requests |
| rabbitmq.resources.limits.cpu | string | `"500m"` | RabbitMQ CPU limits |
| rabbitmq.resources.limits.memory | string | `"512Mi"` | RabbitMQ memory limits |
| rabbitmq.persistence.storageClass | string | `""` | RabbitMQ storage class |
| rabbitmq.persistence.size | string | `"5Gi"` | RabbitMQ PVC size |
| ingress.enabled | bool | `true` | Enable ingress |
| ingress.className | string | `"nginx"` | Ingress class |
| ingress.annotations.cert-manager.io/cluster-issuer | string | `"letsencrypt-prod"` | Cert-manager issuer |
| ingress.host | string | `"taiga.example.com"` | Ingress host |
| ingress.tls.enabled | bool | `true` | Enable TLS |
| ingress.tls.secretName | string | `"taiga-tls"` | TLS secret name |

## Adding a Super User

To add an initial super user, execute the following command in the `taiga-back` container:

```bash
kubectl exec -it deployment/taiga-back -- python manage.py createsuperuser
```

Follow the prompts to create the user.

## Architecture

This chart deploys the following components:

- **taiga-back**: Django backend API (2 replicas)
- **taiga-front**: Nginx frontend (2 replicas)
- **taiga-events**: WebSocket server (1 replica)
- **taiga-async**: Celery async worker (1 replica)
- **taiga-protected**: Media file server (1 replica)
- **postgresql**: Database (1 replica, Recreate strategy)
- **rabbitmq**: Message broker (1 replica, Recreate strategy)

All components share a media PVC mounted by back, async, and protected.

## Security

- No ServiceAccounts are created (Taiga doesn't need to access Kubernetes API)
- Secrets are stored in Kubernetes secrets
- TLS is enabled by default with cert-manager
- Official images are used to minimize vulnerabilities

## Upgrading

Before upgrading, backup your database and media files.

```bash
helm upgrade taiga .
```

## Contributing

Contributions are welcome! Please open issues or pull requests on GitHub.

## License

This chart is licensed under the MIT License.