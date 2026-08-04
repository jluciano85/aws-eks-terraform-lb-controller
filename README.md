# Terraform AWS EKS Module

Este é um módulo Terraform reutilizável para provisionar infraestrutura EKS na AWS (VPC, Cluster, Node Group e Load Balancer Controller).

---

## 📚 Como usar este módulo

Para ver um exemplo prático e funcional de como consumir este módulo agora, acesse a pasta [`examples/complete`](examples/complete/).

Lá você encontrará os arquivos `main.tf`, `locals.tf`, `provider.tf` e `variables.tf` prontos para executar com instruções detalhadas.

---

## 📖 Documentação Técnica (Inputs / Outputs)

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
| <a name="module_aws-load-balancer-controler"></a> [aws-load-balancer-controler](#module\_aws-load-balancer-controler) | [./modules/aws-load-balancer-controller](https://github.com/jluciano85/terraform/tree/master/modules/aws-load-balancer-controller) | n/a |
| <a name="module_eks_cluster"></a> [eks\_cluster](#module\_eks\_cluster) | [./modules/cluster](https://github.com/jluciano85/terraform/tree/master/modules/cluster) | n/a |
| <a name="module_eks_managed_node_group"></a> [eks\_managed\_node\_group](#module\_eks\_managed\_node\_group) | [./modules/managed-node-group](https://github.com/jluciano85/terraform/tree/master/modules/managed-node-group) | n/a |
| <a name="module_eks_network"></a> [eks\_network](#module\_eks\_network) | [./modules/network](https://github.com/jluciano85/terraform/tree/master/modules/network) | n/a |

## Resources

No resources.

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