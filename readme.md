# Terraform Learning Journey

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)

## About This Repository
This repository documents my hands-on journey learning **Terraform and Infrastructure as Code (IaC)**.

My objective is to develop strong infrastructure automation skills and strengthen my expertise in **Golang, Kubernetes, Kubernetes Operators, Docker, and Platform Engineering**.

Rather than focusing only on theory, I use practical exercises and real-world scenarios to understand how infrastructure can be provisioned, configured, and managed through code.

## Learning Objectives

- Master Terraform fundamentals and HCL.
- Understand providers, resources, variables, outputs, and state management.
- Build reusable infrastructure using Terraform modules.
- Manage multiple environments (development, staging, production).
- Automate Docker infrastructure with Terraform.
- Understand resource dependencies and lifecycle management.
- Apply Infrastructure as Code best practices.
- Prepare for Terraform integration into Kubernetes and platform engineering workflows.

## Learning Progress

| Day | Topic | Practical Work |
|---|---|---|
| Day 01 | Terraform Fundamentals | Providers, resources, init, plan, apply, state |
| Day 02 | Variables and Expressions | Variables, outputs, locals, functions |
| Day 03 | Dynamic Resources | count, for_each, conditions, dependencies |
| Day 04 | Terraform Modules | Reusable modules and module outputs |
| Day 05 | Environment Management | Development and staging configuration |
| Day 06 | Docker Provider | Docker containers, images, networks and volumes |
| Day 07 | Advanced Variables and Outputs | tfvars, validation, sensitive variables and outputs |
| Day 08+ | In Progress | More advanced Terraform concepts |

## Practical Projects

### 1. Local Infrastructure Automation with Docker

Using Terraform and the Docker provider, I have automated the provisioning and management of local Docker resources.

**Implemented resources:**
- Docker images
- Docker containers
- Docker networks
- Docker volumes
- PostgreSQL
- Redis
- Nginx
- RAG frontend application

**Concepts explored:**
- Resource dependencies
- Container configuration
- Port mapping
- Persistent storage
- Resource lifecycle
- Terraform state management

### 2. Infrastructure for AI / RAG Applications

I am also exploring how Terraform can help manage the infrastructure of my Retrieval-Augmented Generation (RAG) application.

The objective is to progressively integrate infrastructure automation into an application architecture involving a frontend, a Golang backend, PostgreSQL with pgvector, and an AI model runtime.

## Technologies

- Terraform
- HCL
- Docker
- PostgreSQL
- Redis
- Nginx
- Golang
- Kubernetes

## Working Environment

- Ubuntu on WSL2
- Docker Engine
- Local infrastructure (no cloud dependency for the initial exercises)

## Repository Structure

```text
terraform-learning/
├── README.md
├── day01-fundamentals/
├── day02-variables-expressions/
├── day03-count-foreach/
├── day04-modules/
├── day05-environments/
├── day06-docker-provider/
└── day07-variables-outputs/
```

## My Goal

My goal is to become proficient in Infrastructure as Code and infrastructure automation, with a particular focus on the **Golang + Kubernetes + Terraform ecosystem**.

This repository is continuously evolving as I progress through practical exercises and increasingly realistic infrastructure scenarios.

---

**Learning by building. Automating by coding.**
