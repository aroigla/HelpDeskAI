# 🤖 HelpDeskAI – LangChain + LangGraph + Telegram Bot

**HelpDeskAI** és un assistent modular de suport intern que combina **LangChain** i **LangGraph** per crear un sistema d’IA capaç de respondre preguntes sobre documentació interna, amb una interfície directa via **Telegram Bot**.

---

## 🚀 Funcionalitats
- Ingestió de documents interns (PDF/TXT)
- Cerca semàntica amb embeddings (RAG)
- Memòria de conversa
- Flux d’execució controlat amb LangGraph
- Integració amb Telegram

---

## 🧠 Arquitectura

```
[Usuari Telegram]
   ↓
[Telegram Bot]
   ↓
[FastAPI Backend]
   ↓
[LangGraph Flow → LangChain RAG]
   ↓
[Resposta a Telegram]
```

---

## ⚙️ Instal·lació

### 1️⃣ Clona el projecte
```bash
git clone https://github.com/<el-teu-usuari>/HelpDeskAI.git
cd HelpDeskAI
```

### 2️⃣ Crea l’entorn virtual i instal·la dependències
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### 3️⃣ Configura les variables d’entorn
Crea un fitxer `.env` a l’arrel amb:
```
OPENAI_API_KEY=sk-XXXXX
TELEGRAM_TOKEN=XXXX:YYYY
```

### 4️⃣ Executa el projecte (opció local)
```bash
uvicorn backend.main:app --reload
```
👉 El bot de Telegram s’executarà automàticament en segon pla si executeu `backend/main.py` directament (ex: `python backend/main.py`).

---

## 📘 Ús
1. A Telegram, crea el teu bot amb @BotFather i obté el token.
2. Posa el token a `.env` o a les variables d'entorn.
3. Puja documents a `backend/data/documents/` i indexa'ls:
   ```python
   from backend.utils.loaders import load_and_ingest
   load_and_ingest("backend/data/documents/manual.pdf")
   ```
4. Parla amb el teu bot a Telegram amb `/start` i fes preguntes.

---

## 🧩 Extensible
- ✨ Afegir frontend web (React / Streamlit)
- 🔌 Nous connectors (Slack, Discord, API REST)
- 🧾 Suport multiusuari o empreses
- 🧠 Nous tipus d’agents (HR, Suport tècnic, Producte...)

---

## 🧑‍💻 Autor
**aroigla**  
Projecte educatiu per demostrar habilitats amb:  
LangChain · LangGraph · FastAPI · Telegram Bot · RAG · Python
