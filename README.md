# HelpDesk AI – Chatbot intel·ligent per empreses

## 🏗️ Arquitectura tècnica
```mermaid
graph TD
  subgraph User
    A1[Frontend Web (Next.js)]
    A2[Integracions: Slack/Teams Widget]
  end

  subgraph Backend
    B1[FastAPI Backend]
    B2[Auth Service (JWT)]
    B3[Document Uploader]
    B4[Embeddings Service (OpenAI / HuggingFace)]
    B5[Vector Search (Chroma / FAISS)]
    B6[Chat Service - LLM Response]
  end

  subgraph Infraestructura
    C1[Docker Containers]
    C2[Terraform - AWS ECS/EKS]
    C3[CI/CD - GitHub Actions]
  end

  subgraph Data Layer
    D1[PostgreSQL - Usuaris, Sessions]
    D2[S3 / Bucket - Fitxers PDFs]
    D3[Vector DB - Embeddings]
  end

  subgraph Monitoring
    E1[Grafana]
    E2[CloudWatch / Logs]
  end

  A1 -->|Ask| B6
  A2 -->|Ask| B6
  B6 --> B5
  B5 --> D3
  B4 --> D3
  B3 --> D2
  B1 --> B2
  B1 --> B3
  B1 --> B4
  B1 --> B5
  B1 --> D1
  C3 --> C2
  C2 --> B1
  E1 --> B1
  E2 --> B1
```

## 🧩 Descripció
HelpDesk AI és un chatbot intel·ligent que permet a les empreses crear un sistema de consultes intern basat en la seva documentació (manuals, FAQs, polítiques internes).  
El xatbot respon preguntes contextualitzades i millora la productivitat del personal proporcionant respostes precises i útils.

## 🧰 Stack tècnic
- Backend: FastAPI  
- Frontend: React / Next.js  
- IA: OpenAI API, Hugging Face (embeddings, LLM)  
- Vector DB: Chroma o FAISS per cercar embeddings  
- Infraestructura: Docker, Terraform, AWS ECS/EKS  
- CI/CD: GitHub Actions  
- Storage: S3 per fitxers i documentació  
- Monitoratge: Grafana + CloudWatch

## 🚀 Funcionalitats principals
- Pujar documents PDF/TXT i generar embeddings semàntics  
- Xatbot que respon segons el contingut de la documentació  
- Multiusuari i multiempresa (cada client té la seva base de coneixement)  
- Integració amb Slack, Teams o Web Widget  
- Monitoratge de logs i mètriques d’ús

## 📂 Estructura del projecte (exemple)

## 🚀 Com executar-ho localment
1. Clona el repositori:  
```bash
git clone https://github.com/teunom/helpdesk-ai.git
```
Configura les variables d’entorn per l’API d’OpenAI i AWS

Build i run amb Docker Compose:

```bash
docker-compose up --build
```
Accedeix al frontend a http://localhost:3000

## 📸 Captures (exemple)

Dashboard principal amb llistat de documents

Interfície de xat amb respostes generades per IA

Visualització de logs i mètriques d’ús

## 📅 Roadmap / Properes millores

🔲 MVP amb xat bàsic i respostes OpenAI

🔲 Base de coneixement amb embeddings i vector search

🔲 Multiusuari i multiempresa

🔲 Integració amb Slack / Teams / Web Widget

🔲 Millora IA: respostes multimodals i resum de documents

## 🔗 Links útils

Demo (si està desplegat)

Documentació detallada
