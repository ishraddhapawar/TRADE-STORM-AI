# Autonomous Supply Chain Environment - Hackathon Submission

This document outlines the resources for the OpenEnv Hackathon submission, including the video pitch, Hugging Face Spaces integration, and the training scripts.

## 🎙️ Mini-Video / YouTube Pitch Script (< 2 Minutes)

**[0:00 - 0:15] Hook & Problem**  
"Global supply chains are more fragile than ever. The pandemic, geopolitical shocks, and sudden port closures cost the global economy trillions. What if AI could autonomously manage these risks before they even happen? Welcome to **SST & HUG**, an Autonomous Supply Chain response environment."

**[0:15 - 0:45] The Environment (OpenEnv integration)**  
"Built natively on OpenEnv, SST & HUG simulates a highly dynamic global logistics network spanning factories in China, India, and Mexico, directly routing to global distribution hubs. Our environment doesn't just calculate holding costs—it dynamically introduces random geopolitical shocks, competitive price undercutting, and factory anomalies that the AI agent must react to in real-time."

**[0:45 - 1:15] Why It's Hard & How We Train (Unsloth & TRL)**  
"Managing supply chains requires balancing long-term holding costs against immediate stockout penalties—a classic sparse-reward problem. Using the latest `unsloth` adapters and `trl`'s PPO algorithms, we continuously train our LLaMa-3 agents. By running thousands of Monte-Carlo style rollouts directly through our OpenEnv JSON interfaces, the model learns to shift away from blocked ports before penalties hit."

**[1:15 - 1:45] Frontend & Real-World Utility**  
"It's not just a terminal output—SST & HUG features a premium, multi-tenant React dashboard powered by FastAPI. Humans can watch the AI's 'Oracle' predictions in real-time as it makes autonomous procurement decisions to protect the benchmark budget. It's a venture-ready digital twin."

**[1:45 - 2:00] Call to Action**  
"The supply chain of the future is autonomous. Play the simulation now on our HuggingFace Space, clone the repo to train your own logistics agent with Unsloth, and let's automate global resilience."

---

## 🚀 Hugging Face Spaces Deployment

To deploy this OpenEnv compliant environment natively on Hugging Face Spaces, you need to provide a `Gradio` or `Streamlit` frontend to interact with the LLM API. 

However, since our project uses a highly customized **React + FastAPI** stack, the best way to deploy to HF Spaces is using a **Docker Space**.

### Steps to Deploy to HF Spaces:
1. Create a new Space on huggingface.co, select **Docker** as the SDK.
2. Ensure you have the `Dockerfile` at the root of your project (which has already been set up in our repo).
3. Add the `server/openenv_wrapper.py` we've provided, alongside your `main.py`.
4. Run `git push` to your HuggingFace repository. HF will build the Docker container and expose your FastAPI endpoint.
5. In your Space's `README.md`, ensure you add:
```yaml
title: SST and HUG Autonomous Supply Chain
emoji: 🚢
colorFrom: blue
colorTo: green
sdk: docker
app_port: 8000
```

## 🧠 Model Training
Check out `train_unsloth.py` included in this repository. It sets up an `SFTTrainer` and the environment rollout loop using **Unsloth** for fast LLaMa-3 8B 4-bit fine-tuning directly on Colab!
