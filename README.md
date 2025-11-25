<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | 2.3.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 3.11 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | 2.3.0 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 3.11 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_aas_private_endpoint"></a> [aas\_private\_endpoint](#module\_aas\_private\_endpoint) | ../azure_private_endpoint | n/a |

## Resources

| Name | Type |
|------|------|
| [azapi_resource.aas](https://registry.terraform.io/providers/Azure/azapi/2.3.0/docs/resources/resource) | resource |
| [azurerm_monitor_diagnostic_setting.aas](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_diagnostic_setting) | resource |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_environment"></a> [environment](#input\_environment) | Environnement de déploiement du key vault | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nom complet de la WebApp (ex: WAS-EUR-FR-INT-WEB-EMAILBUILDER-FRONT) | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Nom du Resource Group | `string` | n/a | yes |
| <a name="input_service_plan_id"></a> [service\_plan\_id](#input\_service\_plan\_id) | ID du Service Plan pour héberger la WebApp | `string` | n/a | yes |
| <a name="input_client_affinity_enabled"></a> [client\_affinity\_enabled](#input\_client\_affinity\_enabled) | Should Client Affinity be enabled? | `bool` | `false` | no |
| <a name="input_create_private_endpoint"></a> [create\_private\_endpoint](#input\_create\_private\_endpoint) | Paramètre utilisé si nous voulons forcer la création d'un private endpoint.<br/>  Dans ce cas la variable "public\_network\_access\_enabled" sera bypassée pour la création de la ressource "Private endpoint". Mais aura<br/>  quand même un impact sur l'accès public de l'api app service. | `bool` | `false` | no |
| <a name="input_enable_logs_analytics"></a> [enable\_logs\_analytics](#input\_enable\_logs\_analytics) | Activer ou non les log analytics (permet une meilleurs analyse des évènements) | `bool` | `false` | no |
| <a name="input_health_check_path"></a> [health\_check\_path](#input\_health\_check\_path) | health\_check\_path | `string` | `null` | no |
| <a name="input_https_only"></a> [https\_only](#input\_https\_only) | Should the Linux Web App require HTTPS connections. | `bool` | `true` | no |
| <a name="input_identity_type"></a> [identity\_type](#input\_identity\_type) | Type identité à activer sur la ressource ('UserAssigned' et 'SystemAssigned' sont les eules valeurs autorisées) | `string` | `"SystemAssigned"` | no |
| <a name="input_location"></a> [location](#input\_location) | Localisation Azure | `string` | `"westeurope"` | no |
| <a name="input_metric_category"></a> [metric\_category](#input\_metric\_category) | The name of a Diagnostic Metric Category for this Resource | `string` | `"AllMetrics"` | no |
| <a name="input_metric_enabled"></a> [metric\_enabled](#input\_metric\_enabled) | Is this Diagnostic Metric enabled? | `bool` | `false` | no |
| <a name="input_network_rules_allowed_ips"></a> [network\_rules\_allowed\_ips](#input\_network\_rules\_allowed\_ips) | List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are allowed. /31 CIDRs, /32 CIDRs, and Private IP address ranges (as defined in RFC 1918), are not allowed. | <pre>list(object({<br/>    priority    = number<br/>    action      = string<br/>    name        = string<br/>    description = string<br/>    ipAddress   = string<br/>  }))</pre> | `null` | no |
| <a name="input_network_rules_default_action"></a> [network\_rules\_default\_action](#input\_network\_rules\_default\_action) | Specifies the default action of allow or deny when no other rules match | `string` | `"Deny"` | no |
| <a name="input_outbound_config_routed_internet_traffic"></a> [outbound\_config\_routed\_internet\_traffic](#input\_outbound\_config\_routed\_internet\_traffic) | Should all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied ? | `bool` | `false` | no |
| <a name="input_private_endpoint_subnet_name"></a> [private\_endpoint\_subnet\_name](#input\_private\_endpoint\_subnet\_name) | Subnet ou sera déployé le private endpoint | `string` | `null` | no |
| <a name="input_private_endpoint_virtual_network_name"></a> [private\_endpoint\_virtual\_network\_name](#input\_private\_endpoint\_virtual\_network\_name) | VNET ou sera déployé le private endpoint | `string` | `null` | no |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | Autoriser l'accès public ? | `bool` | `false` | no |
| <a name="input_stack_name"></a> [stack\_name](#input\_stack\_name) | Nom du stack utilisé, peut être DOTNETCORE, PHP, NODE, PYTHON, JAVA | `string` | `null` | no |
| <a name="input_stack_version"></a> [stack\_version](#input\_stack\_version) | Version de la stack utilisée | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map de tags | `map(string)` | `{}` | no |
| <a name="input_user_assigned_identity_id"></a> [user\_assigned\_identity\_id](#input\_user\_assigned\_identity\_id) | ID de l'UAI | `string` | `null` | no |
| <a name="input_virtual_network_resource_group_name"></a> [virtual\_network\_resource\_group\_name](#input\_virtual\_network\_resource\_group\_name) | Nom du resource group du réseau virtuel (VNET) ou sera créé le private endpoint, obligatoire si le storage account a un private endpoint | `string` | `null` | no |
| <a name="input_virtual_network_subnet_id"></a> [virtual\_network\_subnet\_id](#input\_virtual\_network\_subnet\_id) | ID du subnet utilisé pour le VNET integration | `string` | `null` | no |
| <a name="input_workspace_id"></a> [workspace\_id](#input\_workspace\_id) | ID du Log Analytics Workspace | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_api_app_service_id"></a> [api\_app\_service\_id](#output\_api\_app\_service\_id) | n/a |
<!-- END_TF_DOCS -->