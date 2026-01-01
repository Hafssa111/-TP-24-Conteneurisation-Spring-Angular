# TP 21 - Architecture Micro-services avec WebClient

## 📋 Description

Ce projet implémente une architecture micro-services avec Spring Boot, Eureka Server et WebClient pour la communication inter-services.

### 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Eureka Server │    │  Service Client │    │   Service Car   │
│     (Port 8761) │◄──►│    (Port 8081)  │◄──►│    (Port 8082)  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
       ▲                         ▲                         ▲
       │                         │                         │
       └───────────┬─────────────┴───────────┬─────────────┘
                   │                         │
           Service Discovery      Communication WebClient
```

## 🚀 Services

### 1. Eureka Server (Port 8761)
- **Rôle** : Service Registry
- **Fonctionnalité** : Enregistrement et découverte des services
- **Accès** : http://localhost:8761

### 2. Service Client (Port 8081)
- **Rôle** : Gestion des clients
- **Base de données** : H2 (in-memory)
- **Endpoints** :
  - `GET /api/clients` - Lister tous les clients
  - `GET /api/clients/{id}` - Récupérer un client par ID
  - `POST /api/clients` - Créer un nouveau client

### 3. Service Car (Port 8082)
- **Rôle** : Gestion des voitures avec communication inter-services
- **Base de données** : H2 (in-memory)
- **Endpoints** :
  - `GET /api/cars` - Lister toutes les voitures (avec enrichissement client)
  - `POST /api/cars` - Créer une nouvelle voiture
  - `GET /api/cars/byClient/{clientId}` - Lister les voitures d'un client
  - `GET /api/test/client/{id}` - Test direct WebClient

## 🛠️ Technologies Utilisées

- **Spring Boot 3.2.0** - Framework principal
- **Spring Cloud 2023.0.0** - Microservices
- **Eureka Server** - Service Discovery
- **WebClient** - Client HTTP réactif pour communication inter-services
- **Spring Data JPA** - Accès aux données
- **H2 Database** - Base de données en mémoire
- **Maven** - Gestion des dépendances
- **Java 17** - Langage de programmation

## 📁 Structure du Projet

```
TP-21-Architecture-Micro-services-avec-WebClient/
├── pom.xml                           # POM parent (Eureka Server)
├── src/
│   ├── main/
│   │   ├── java/com/example/eurekaserver/
│   │   │   └── EurekaServerApplication.java
│   │   └── resources/
│   │       └── application.yml       # Config Eureka Server
├── service-client/
│   ├── pom.xml                       # POM Service Client
│   └── src/
│       ├── java/com/example/client/
│       │   ├── ServiceClientApplication.java
│       │   ├── entities/Client.java
│       │   ├── repositories/ClientRepository.java
│       │   └── web/ClientController.java
│       └── resources/application.yml # Config Service Client
├── service-car/
│   ├── pom.xml                       # POM Service Car
│   └── src/
│       ├── java/com/example/car/
│       │   ├── ServiceCarApplication.java
│       │   ├── entities/Car.java
│       │   ├── entities/Client.java
│       │   ├── repositories/CarRepository.java
│       │   ├── config/WebClientConfig.java
│       │   ├── services/ClientApi.java
│       │   ├── web/CarController.java
│       │   └── web/TestController.java
│       └── resources/application.yml # Config Service Car
├── start-services.bat               # Script de démarrage
├── test-requests.http               # Fichier de tests HTTP
└── README.md                        # Ce fichier
```

## 🚀 Démarrage Rapide

### Prérequis
- Java 17+
- Maven 3.6+
- Windows (pour le script .bat)

### 1. Cloner le projet
```bash
git clone https://github.com/Hafssa111/TP-21-Architecture-Micro-services-avec-WebClient.git
cd TP-21-Architecture-Micro-services-avec-WebClient
```

### 2. Démarrer les services
```bash
# Windows
./start-services.bat

# Ou manuellement :
# Terminal 1 - Eureka Server
mvn spring-boot:run

# Terminal 2 - Service Client
cd service-client && mvn spring-boot:run

# Terminal 3 - Service Car  
cd service-car && mvn spring-boot:run
```

### 3. Vérifier l'installation
- **Eureka Dashboard** : http://localhost:8761
- **Service Client** : http://localhost:8081/api/clients
- **Service Car** : http://localhost:8082/api/cars

## 🧪 Tests d'API

### Créer des clients
```http
POST http://localhost:8081/api/clients
Content-Type: application/json

{
  "nom": "Salma",
  "age": 22
}

POST http://localhost:8081/api/clients
Content-Type: application/json

{
  "nom": "Ahmed", 
  "age": 30
}
```

### Créer des voitures
```http
POST http://localhost:8082/api/cars
Content-Type: application/json

{
  "marque": "Toyota",
  "modele": "Yaris",
  "clientId": 1
}

POST http://localhost:8082/api/cars
Content-Type: application/json

{
  "marque": "Renault",
  "modele": "Clio", 
  "clientId": 1
}
```

### Tester les endpoints
```http
# Lister toutes les voitures (avec enrichissement client via WebClient)
GET http://localhost:8082/api/cars

# Lister les voitures d'un client spécifique
GET http://localhost:8082/api/cars/byClient/1

# Test direct WebClient
GET http://localhost:8082/api/test/client/1

# Lister tous les clients
GET http://localhost:8081/api/clients
```

## 🔧 Configuration

### WebClient Configuration
```java
@Configuration
public class WebClientConfig {
    @Bean
    @LoadBalanced
    public WebClient.Builder webClientBuilder() {
        return WebClient.builder();
    }
}
```

### Service Discovery avec Eureka
```yaml
eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka
```

### Communication Inter-Services
```java
@Service
public class ClientApi {
    private final WebClient.Builder builder;
    
    public Client findClientById(Long id) {
        return builder.build()
                .get()
                .uri("http://SERVICE-CLIENT/api/clients/" + id)
                .retrieve()
                .bodyToMono(Client.class)
                .block();
    }
}
```

## ✅ Scénario de Test Validé

1. ✅ **Démarrage des services** : Eureka Server, Service Client, Service Car
2. ✅ **Enregistrement Eureka** : Tous les services s'enregistrent correctement
3. ✅ **Création de clients** : Service Client fonctionne avec H2
4. ✅ **Création de voitures** : Service Car fonctionne avec H2
5. ✅ **Communication WebClient** : Service Car récupère les clients via WebClient
6. ✅ **Enrichissement de données** : Les voitures incluent les informations des clients
7. ✅ **Load Balancing** : WebClient avec @LoadBalanced fonctionne

## 🎯 Points Clés Démontrés

- ✅ **Service Discovery** : Eureka Server pour l'enregistrement automatique
- ✅ **Communication Réactive** : WebClient pour les appels inter-services
- ✅ **Load Balancing** : @LoadBalanced pour la répartition de charge
- ✅ **Base de données** : H2 pour le développement rapide
- ✅ **Architecture Microservices** : Séparation claire des responsabilités
- ✅ **API REST** : Endpoints RESTful complets

## 📝 Résultats des Tests

```json
// Client créé
{
  "id": 1,
  "nom": "Salma",
  "age": 22
}

// Voiture avec enrichissement client
{
  "id": 1,
  "marque": "Toyota", 
  "modele": "Yaris",
  "clientId": 1,
  "client": {
    "id": 1,
    "nom": "Salma",
    "age": 22
  }
}
```

## 🎉 Conclusion

Ce projet démontre avec succès :
- L'architecture micro-services avec Spring Cloud
- La communication inter-services avec WebClient
- Le service discovery avec Eureka
- L'enrichissement de données entre services
- Une configuration moderne avec Spring Boot 3.2.0

**Auteur** : Hafssa111  
**Date** : 2026  
**Technologies** : Spring Boot, Spring Cloud, Eureka, WebClient, H2
