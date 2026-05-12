# AKS + AGIC + WAF + cert-manager + Let's Encrypt


![Azure](https://img.shields.io/badge/Azure-0078D4?logo=microsoftazure&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![AGIC](https://img.shields.io/badge/AGIC-Application%20Gateway%20Ingress%20Controller-blue)
![WAF](https://img.shields.io/badge/WAF-Enabled-green)
![cert-manager](https://img.shields.io/badge/cert--manager-TLS-blue)
![LetsEncrypt](https://img.shields.io/badge/Let's%20Encrypt-003A70?logo=letsencrypt&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white)

---

## 📋 Índice
1. [🔰 Diagrama Contextual AGIC](#1-diagrama-contextual-agic)
2. [🛡️ AGIC + WAF v2](#2-agic--waf-v2)
3. [🔐 Cert-Manager + Let's Encrypt](#3-cert-manager--lets-encrypt)
4. [📂 Estrutura YAMLs (01→05)](#4-estrutura-yamls-01→05)
5. [⚙️ Deploy Sequencial](#5-deploy-sequencial)
6. [✅ Verificação Status](#6-verificação-status)
7. [⚡ Imperativo vs Declarativo](#imperativo-vs-declarativo)

---

## 📁 Estrutura Projeto

Arquitetura Kubernetes segura usando **Azure Application Gateway**, **WAF**, **TLS automático** e **Ingress Controller

---

## 2️⃣ Azure Application Gateway Ingress Controller (AGIC) com WAF

![WAF](images/waf1.png)
![Application Gateway](images/WAF.png)


O **AGIC** integra o **Azure Application Gateway** ao **Kubernetes**, permitindo que clusters do **Azure Kubernetes Service (AKS)** usem o gateway como **Ingress Controller**.  

Fornece:

- **Balanceamento de carga de camada 7**  
- **Segurança com WAF**  
- **Gerenciamento de tráfego nativo do Azure** para aplicações em contêiner  

- **Fornecedor:** Microsoft  
- **Código-fonte:** Open source (GitHub)  
- **Objetivo:** Expor serviços Kubernetes com balanceamento e segurança corporativos  

Documentação oficial:  
[https://learn.microsoft.com/en-us/azure/application-gateway/overview)](https://learn.microsoft.com/en-us/azure/application-gateway/overview)

---

### 2.1 Funcionalidades do AGIC

![AGIC](images/agic-overview.png)

- Conecta Kubernetes Ingress ao Application Gateway  
- Alta performance  
- Segurança centralizada  

Documentação:  
[https://learn.microsoft.com/en-us/azure/application-gateway/ingress-controller-overview](https://learn.microsoft.com/en-us/azure/application-gateway/ingress-controller-overview)

---

## 3️⃣ 🚀 Cert-Manager

![cert-manager](images/cert-manager-diagram.svg)

O **cert-manager** automatiza a emissão, renovação e gerenciamento do ciclo de vida de **certificados X.509** em ambientes **Kubernetes** e **Red Hat OpenShift**.  

- Mantido pela **CNCF**  
- Padrão de fato para gerenciamento de identidades e TLS  
- Integração nativa com **ACME (Let's Encrypt)** e outras CAs  
- Emissão e renovação automática de TLS  

Documentação:  
[htps://cert-manager.io/docs](https://cert-manager.io/docs/)

| Métrica        | Detalhe                                             |
| -------------- | --------------------------------------------------- |
| Lançamento     | 2017, pela Jetstack (hoje parte da Venafi/CyberArk) |
| Projeto CNCF   | Graduado em novembro de 2024                        |

---

### 3.1 Certificados Let's Encrypt

![Lets Encrypt](images/letsencrypt-logo-horizontal.svg)

- TLS gratuito e automático  
- Renovação automática  
- Alta confiabilidade  

Documentação:  
[https://letsencrypt.org/docs/](https://letsencrypt.org/docs/)

---

## 4️⃣ Fluxo de Requisição

```text
1️⃣ Internet
   │
2️⃣ Azure Application Gateway (WAF)
   │
3️⃣ AGIC (Ingress Controller)
   │
4️⃣ Kubernetes Ingress
   │
5️⃣ Service
   │
6️⃣ Pods (Aplicação)
````

---

Este código não está concluido, ele é destinado a arquitetura descrita abaixo:


Arquitetura enterprise AKS com **App Gateway v2 WAF + AGIC + Cert-Manager Let's Encrypt**.

#  5️⃣ Kubernetes: Imperativo vs Declarativo

## IMPERATIVO - exemplo

````bash
# COMANDOS que criam recursos passo a passo
kubectl create ns gateway                    # Cria namespace
kubectl run nginx --image=nginx -n gateway   # Cria pod
kubectl expose pod/nginx --port=80 -n gateway # Cria service
kubectl create ingress demo --class=nginx    # Cria ingress
````


## DECLARATIVO - exemplo

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: exemplo
  namespace: gateway
spec:
  ingressClassName: nginx
  rules:
  - host: app.exemplo.com
    http:
      paths:
      - path: /
        backend:
          service:
            name: nginx
            port:
              number: 78   
```
- Vantagens:

```bash
kubectl apply -f 05-ingress.yaml  # Sempre deixa igual
git diff                           # Versionado no Git
kubectl diff -f 05-ingress.yaml    # Preview mudanças
```




| Problema              | Imperativo (kubectl create) | Declarativo (YAML + apply)         |
| --------------------- | --------------------------- | ---------------------------------- |
| Nada versionado       | ❌ Sequência de etapas perdidas | ✅ Git + git diff                   |
| Impossível repetir    | ❌ Não reproduz exato estado | ✅ kubectl apply -f sempre igual    |
| Alterar só necessário | ❌ Refaz tudo sem eficiência | ✅ kubectl diff -f arquivo.yaml     |
| Estado atual          | ❌ kubectl get manual        | ✅ kubectl get -o yaml > atual.yaml |

# 6️⃣ Tabela Completa AGIC-WAF-AKS com Benefícios Namespaces

| #  | Nome Arquivo          | Namespace    | Finalidade                | Benefícios Namespaces                 |
| -- | --------------------- | ------------ | ------------------------- | ------------------------------------- |
| 02 | 02-cert-manager.yaml  | cert-manager | Cert-Manager (CRDs+TLS)   | 🔒 RBAC escopo + Azure Policy         |
| 03 | 03-clusterissuer.yaml | cluster      | Let's Encrypt HTTP01 AGIC | 🔒 Isolamento TLS secrets             |
| 04 | 04-app.yaml           | app          | Nginx app + Service       | ⚡ Quotas CPU/Memória                  |
| 05 | 05-appgw-ingress.yaml | app          | Ingress AGIC + TLS auto   | 🌐 Isolamento tráfego NetworkPolicies |
| 

#  🛡️ Segurança e Normas por Arquivo

| Namespace    | RBAC + NetworkPolicies | Azure Policy   | Isolamento            |
| ------------ | ---------------------- | -------------- | --------------------- |
| cert-manager | ✅ Menor privilégio TLS | ✅ Conformidade | Secrets isolados      |
| app          | ✅ App vs Cert-Manager  | ✅ Auditoria    | Sem lacunas segurança |



### ⚡ Gerenciamento e Performance

| Namespace    | Quotas          | Multi-tenancy       | Observability             | Custos                 |
| ------------ | --------------- | ------------------- | ------------------------- | ---------------------- |
| app          | ✅ CPU/Memória   | ✅ Equipes isoladas  | ✅ Logs métricas separadas | ✅ Billing otimizado    |
| cert-manager | ✅ TLS resources | ✅ Automação isolada | ✅ Certificate monitoring  | ✅ Zero impacto cluster |



