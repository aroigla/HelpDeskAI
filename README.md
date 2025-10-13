# HelpDesk AI – Chatbot intel·ligent per empreses

## 🏗️ Arquitectura tècnica
(Aquí enganxaràs el teu diagrama Mermaid)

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
Copiar código
docker-compose up --build
Accedeix al frontend a http://localhost:3000
```
