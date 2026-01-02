# TP 26 : Microservice Observable & Résilient

## Objectifs
Ce TP vise à implémenter un microservice observable et résilient avec les technologies suivantes :
- **MySQL** : Base de données persistante
- **Actuator** : Monitoring et observabilité des microservices Spring Boot
- **Profiles** : Gestion des environnements (dev, prod, test)
- **Wait Strategy** : Stratégie d'attente pour les conteneurs Docker
- **Resilience4j** : Patterns de résilience (Circuit Breaker, Retry, Rate Limiter)
- **Multi-instances** : Gestion de plusieurs instances du microservice

## Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Client App    │    │  API Gateway    │    │   Discovery     │
│                 │───▶│                 │───▶│   Service       │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │  Microservice   │
                       │  Observable &   │
                       │   Résilient     │
                       │                 │
                       │ ┌─────────────┐ │
                       │ │ Resilience4j│ │
                       │ │ Actuator    │ │
                       │ │ MySQL       │ │
                       │ └─────────────┘ │
                       └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │     MySQL       │
                       │   Database      │
                       └─────────────────┘
```

## Technologies
- Java 17+
- Spring Boot 3.x
- Spring Cloud
- MySQL 8.x
- Docker & Docker Compose
- Resilience4j
- Spring Boot Actuator
- Maven
