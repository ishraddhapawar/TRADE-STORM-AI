# 🏗️ SST & HUG — Autonomous Supply Chain Builder
## OpenEnv Hackathon Submission — Technical Writeup

### 🎥 Video Pitch
[Insert Video Link Here]

---

### 🚢 1. Overview
**SST & HUG** is a standardized, agentic reinforcement learning environment for global supply chain optimization. Built on top of the **OpenEnv** framework, it challenges AI agents (and humans) to manage a high-stakes logistics network across 6 global regions. 

The environment simulates real-world volatility, including:
- **Geopolitical Shocks**: Sudden port closures and routing delays.
- **Demand Anomaly**: Random spikes or collapses in regional market demand.
- **Economic Shifts**: Dynamic factory unit costs and shipping fluctuations.

---

### 🛠️ 2. Technology Stack & Architecture

#### **Standardized Environment (OpenEnv)**
We implemented a robust environment wrapper (`server/openenv_wrapper.py`) that strictly follows the OpenEnv specification. This allows any external LLM or RL agent to interact with the simulation via a clean, turn-based JSON API.

#### **Backend (FastAPI & Python)**
The core simulation engine handles complex state management, including:
- **Lead-Time Simulation**: Accounting for variable transit times from different global ports.
- **Financial Rubrics**: A multi-dimensional reward system that penalizes stockouts and overstocking while rewarding net balance growth.

#### **Frontend (React & Vite)**
We built a premium, editorial-grade dashboard to visualize the simulation:
- **Interactive Global Map**: Built with Leaflet.js to show real-time shipment status and port health.
- **AI Oracle**: A built-in LLM advisory system that translates raw simulation data into strategic recommendations.
- **KPI Dashboards**: High-fidelity charts (Recharts) for financial and inventory performance tracking.

---

### 🧠 3. Training & Evidence
Our submission includes evidence of training using the **Unsloth** and **Hugging Face TRL** frameworks. 

- **Model**: LLaMa-3 8B (Fine-tuned using LoRA adapters).
- **Technique**: Supervised Fine-Tuning (SFT) on expert-generated logistics trajectories.
- **Performance**: We used **Unsloth** to achieve a 2x speedup in training time, allowing for rapid iteration on procurement strategies.
- **Evidence**: See `training_curves.png` in the repository for our loss convergence and reward metrics.

---

### 🚀 4. How to Run Locally

1. **Install Dependencies**:
   ```bash
   pip install -r server/requirements.txt
   npm install
   ```
2. **Launch Backend**:
   ```bash
   python server/main.py
   ```
3. **Launch Frontend**:
   ```bash
   npm run dev
   ```

---

### 🌍 5. Vision
SST & HUG demonstrates how LLMs can evolve from simple chatbots into **Autonomous Operators**. By providing a standardized OpenEnv interface, we bridge the gap between high-level reasoning and low-level logistics execution.

---

### 📝 6. Hackathon Metadata
- **Category**: Logistics & Supply Chain
- **Framework**: OpenEnv
- **Training Tooling**: Unsloth, TRL, Transformers
- **Deployment**: Hugging Face Docker Space
