# Exemplo de Consumo: Infraestrutura EKS na AWS

Este diretório contém um exemplo funcional de como consumir o módulo Terraform para provisionar um cluster EKS completo na AWS.

## 📁 Arquivos

- **`main.tf`**: Chama o módulo `eks` do GitHub.
- **`locals.tf`**: Define as tags organizacionais.
- **`variables.tf`**:  Declara a variável region para definir a região AWS de implantação.
- **`provider.tf`**: Configura os provedores AWS, Kubernetes, Helm e o Backend S3.

## 🚀 Pré-requisitos

- Terraform `>= 1.0.0` instalado.
- AWS CLI configurado com credenciais válidas.
- Chave SSH pública adicionada ao GitHub (para baixar o módulo privado).

## 🛠️ Configuração Inicial (Backend S3)

O arquivo `provider.tf` está configurado para salvar o estado no S3. **Você precisa alterar o bucket para o seu.**

Abra o `provider.tf` e altere este trecho:

```hcl
backend "s3" {
  bucket = "seu-bucket-aqui"   # Substitua pelo nome do seu bucket S3
  key    = "consumidor/terraform.tfstate"
  region = "us-east-1"
}
```

## ▶️ Como Executar

No terminal, execute os comandos abaixo:

```bash
terraform init
terraform plan
terraform apply
```

*(A criação do cluster pode demorar de 10 a 15 minutos).*

## ✅ Verificando o Resultado

Após o `apply`, conecte-se ao cluster e verifique os pods:

```bash
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster
kubectl get nodes
kubectl get pods -n kube-system
```

## 🧹 Destruindo a Infraestrutura

Para evitar custos:

```bash
terraform destroy
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5.0 |
| <a name="requirement_helm"></a> [helm](#requirement\_helm) | ~> 2.12 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | ~> 2.23 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_eks"></a> [eks](#module\_eks) | git@github.com:jluciano85/terraform.git | master |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_region"></a> [region](#input\_region) | Região AWS para provisionar os recursos | `string` | `"us-east-1"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->