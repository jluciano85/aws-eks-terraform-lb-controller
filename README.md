# AWS EKS com Terraform e AWS Load Balancer Controller

Módulo Terraform que provisiona um cluster **Amazon EKS** completo: rede própria, plano de controle, nós em subnets privadas e o **AWS Load Balancer Controller** instalado via Helm, com permissões por **IRSA** (IAM Roles for Service Accounts), sem nenhuma chave de acesso estática dentro do cluster.

Projeto de estudo, construído para praticar Terraform modular e EKS de ponta a ponta. O resultado final é o cluster com o controller em `2/2 READY`, pronto para criar ALBs a partir de recursos `Ingress`.

---

## Arquitetura

```mermaid
flowchart TB
    user([Usuário / Internet]) --> alb

    subgraph vpc["VPC 10.0.0.0/16"]
        igw[Internet Gateway]

        subgraph pub["Subnets públicas · 1a e 1b"]
            alb["ALB<br/>(criado pelo controller)"]
            nat[NAT Gateway]
            eni[ENIs do plano de controle EKS]
        end

        subgraph priv["Subnets privadas · 1a e 1b"]
            nodes["Managed Node Group<br/>(nós EC2)"]
            lbc["Pod do AWS Load Balancer Controller<br/>ServiceAccount com IRSA"]
        end
    end

    igw --- pub
    nodes -- saída para a internet --> nat
    alb --> nodes
    lbc -. AssumeRoleWithWebIdentity .-> sts[AWS STS / IAM via OIDC]
    lbc -. cria e atualiza .-> alb
```

## O que o módulo cria

| Submódulo | Recursos |
| --- | --- |
| `network` | VPC, 2 subnets públicas e 2 privadas em zonas diferentes, Internet Gateway, NAT Gateway com Elastic IP e tabelas de rotas. As subnets recebem as tags `kubernetes.io/role/elb` e `kubernetes.io/role/internal-elb` para o controller saber onde criar os load balancers. |
| `cluster` | Cluster EKS, IAM Role do cluster e **IAM OIDC Provider**, que permite aos pods assumirem roles da AWS. |
| `managed-node-group` | Node group gerenciado nas subnets privadas, com IAM Role e as políticas de worker, CNI e leitura do ECR. |
| `aws-load-balancer-controller` | IAM Policy e IAM Role com trust restrito à ServiceAccount `kube-system/aws-load-balancer-controller`, a ServiceAccount anotada com a role e o chart Helm do controller. |

## Decisões técnicas

- **Módulos separados por responsabilidade.** Rede, cluster, nós e controller podem ser lidos, testados e reutilizados de forma independente. Os IDs passam de um módulo para outro por outputs.
- **IRSA em vez de credenciais.** O controller assume a própria role via OIDC (`sts:AssumeRoleWithWebIdentity`), e a trust policy aceita apenas aquela ServiceAccount daquele namespace. Nenhuma access key fica no cluster.
- **Nós em subnets privadas.** Os nós não têm IP público e saem para a internet pelo NAT Gateway.
- **State remoto no S3.** O exemplo usa backend S3, para o state não ficar na máquina local.
- **Qualidade automatizada.** Hooks de pre-commit rodam `terraform fmt`, `terraform validate` e `terraform-docs`, que gera a documentação de inputs e outputs no fim deste README.

## Problemas que resolvi no caminho

**Dependência cíclica entre o cluster e os providers Kubernetes/Helm.**
Os providers `kubernetes` e `helm` precisam se conectar a um cluster que o próprio Terraform ainda está criando. A solução foi configurar esses providers a partir do kubeconfig local (`~/.kube/config`), gerado com `aws eks update-kubeconfig` depois que o cluster existe.

**Erro 401 do EC2Metadata ao iniciar o controller.**
O controller tentava descobrir a VPC consultando o metadata da instância (EC2Metadata) e recebia erro 401, porque o metadata não estava acessível de dentro do pod. Passei o `vpc_id` da VPC como output do módulo `network` até o módulo do controller e informei esse valor ao chart (`vpcId`), para o controller não precisar consultar o metadata.

## Como usar

### Pré-requisitos

- Terraform >= 1.0
- AWS CLI configurado com permissão para criar VPC, EKS, IAM e EC2
- `kubectl` e `helm` instalados
- Um bucket S3 para o state

### Passo a passo

```bash
git clone https://github.com/jluciano85/aws-eks-terraform-lb-controller.git
cd aws-eks-terraform-lb-controller/examples/complete

# 1. Ajuste o bucket e a chave do backend em provider.tf

# 2. Crie a infraestrutura
terraform init
terraform plan
terraform apply

# 3. Configure o acesso ao cluster
aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster

# 4. Confira o controller
kubectl get deployment -n kube-system aws-load-balancer-controller
```

> **Importante:** copie também o `variables.tf` do exemplo, porque ele define a região da AWS.

### Como destruir

```bash
# Apague antes os Ingress e Services do tipo LoadBalancer,
# senão os ALBs criados pelo controller ficam órfãos e impedem a remoção da VPC
kubectl delete ingress --all --all-namespaces

terraform destroy
```

## Custo estimado

Valores aproximados em `us-east-1`, enquanto o ambiente estiver ligado. Confira sempre na [calculadora da AWS](https://calculator.aws/).

| Recurso | Custo aproximado |
| --- | --- |
| Plano de controle do EKS | ~ US$ 0,10/hora (~ US$ 73/mês) |
| NAT Gateway | ~ US$ 0,045/hora + tráfego (~ US$ 33/mês) |
| 1 nó do node group (instância padrão t3.medium) | ~ US$ 0,04/hora (~ US$ 30/mês) |
| ALB, quando criado por um Ingress | ~ US$ 0,0225/hora + uso |

Para estudo, o recomendado é criar, testar e rodar `terraform destroy` no mesmo dia.

## Próximos passos

- [ ] Publicar versões com tags (`v1.0.0`) e referenciar `?ref=v1.0.0` no exemplo
- [ ] Atualizar a versão do chart do AWS Load Balancer Controller e a IAM policy correspondente
- [ ] Tornar tamanho e tipo de instância do node group configuráveis por variável
- [ ] Restringir o acesso ao endpoint público do cluster a IPs conhecidos
- [ ] Adicionar um pipeline no GitHub Actions com `fmt`, `validate` e `tflint`

---

## Documentação técnica (gerada pelo terraform-docs)

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5.0 |
| <a name="requirement_helm"></a> [helm](#requirement\_helm) | ~> 2.12 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | ~> 2.23 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_aws-load-balancer-controler"></a> [aws-load-balancer-controler](#module\_aws-load-balancer-controler) | [./modules/aws-load-balancer-controller](https://github.com/jluciano85/terraform/tree/master/modules/aws-load-balancer-controller) | n/a |
| <a name="module_eks_cluster"></a> [eks\_cluster](#module\_eks\_cluster) | [./modules/cluster](https://github.com/jluciano85/terraform/tree/master/modules/cluster) | n/a |
| <a name="module_eks_managed_node_group"></a> [eks\_managed\_node\_group](#module\_eks\_managed\_node\_group) | [./modules/managed-node-group](https://github.com/jluciano85/terraform/tree/master/modules/managed-node-group) | n/a |
| <a name="module_eks_network"></a> [eks\_network](#module\_eks\_network) | [./modules/network](https://github.com/jluciano85/terraform/tree/master/modules/network) | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cidr_block"></a> [cidr\_block](#input\_cidr\_block) | Networking CIDR block for the VPC | `string` | n/a | yes |
| <a name="input_project_name"></a> [project\_name](#input\_project\_name) | Project name for tagging resources (Name tag) | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | AWS Region to create the resources | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the AWS resources | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ca"></a> [ca](#output\_ca) | n/a |
| <a name="output_endpoint"></a> [endpoint](#output\_endpoint) | n/a |
| <a name="output_oidc"></a> [oidc](#output\_oidc) | n/a |
<!-- END_TF_DOCS -->
