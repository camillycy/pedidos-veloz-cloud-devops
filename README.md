# Pedidos Veloz

Plataforma de pedidos baseada em microsserviços desenvolvida com foco em práticas modernas de **Cloud DevOps**, utilizando **Docker**, **Kubernetes**, **CI/CD**, **observabilidade** e **Infraestrutura como Código (IaC)**.

O projeto foi desenvolvido com base no cenário da empresa fictícia **Loja Veloz**, que precisava reduzir indisponibilidades durante deploys, melhorar escalabilidade e aumentar a rastreabilidade de falhas em uma arquitetura distribuída.

---

## Arquitetura da Solução

A aplicação é composta pelos seguintes microsserviços:

* **Gateway API** → roteamento das requisições;
* **Pedidos Service** → criação e consulta de pedidos;
* **Pagamentos Service** → processamento/simulação de pagamentos;
* **Estoque Service** → controle de estoque;
* **MySQL** → persistência de dados.

---

## Tecnologias Utilizadas

* Java 21
* Spring Boot
* Docker
* Docker Compose
* Kubernetes
* GitHub Actions
* Terraform
* Prometheus
* OpenTelemetry

---

## Ambiente Local com Docker Compose

### Pré-requisitos

Antes de executar o projeto, certifique-se de possuir:

* Docker Desktop instalado
* Docker Compose configurado

### Executando Localmente

Clone o repositório:

```bash
git clone 
cd Pedidos-Veloz
```

Suba toda a arquitetura:

```bash
docker-compose up --build
```

---

## Serviços e Portas

| Serviço            | Porta |
| ------------------ | ----- |
| Gateway            | 80    |
| Pedidos Service    | 8081  |
| Pagamentos Service | 8082  |
| Estoque Service    | 8083  |
| MySQL              | 3307  |

---

## Kubernetes

Os manifests Kubernetes encontram-se na pasta:

```bash
K8S/
```

Para aplicar os recursos:

```bash
kubectl apply -f K8S/
```

Recursos implementados:

* Deployments
* Services
* ConfigMap
* Secret
* Namespace
* Ingress
* HPA (Horizontal Pod Autoscaler)
* Readiness Probe
* Liveness Probe

---

## CI/CD

O projeto utiliza **GitHub Actions** para automação do processo de build e validações básicas dos microsserviços.

Pipeline atual:

* Checkout do código;
* Build dos microsserviços;
* Execução de validações;
* Build das imagens Docker.

---

## Observabilidade

A arquitetura contempla uma proposta de observabilidade utilizando:

* **Prometheus** → coleta de métricas;
* **OpenTelemetry** → tracing distribuído;
* **Grafana** → visualização de dashboards.

---

## Infraestrutura como Código

A estrutura inicial de infraestrutura foi modelada utilizando **Terraform**, permitindo evolução futura para provisionamento automatizado de ambientes cloud-native.
