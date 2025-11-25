variable "name" {
  type        = string
  description = "Nom complet de la WebApp (ex: WAS-EUR-FR-INT-WEB-EMAILBUILDER-FRONT)"
}

variable "location" {
  type        = string
  description = "Localisation Azure"
  default     = "westeurope"
}

variable "resource_group_name" {
  type        = string
  description = "Nom du Resource Group"
}

variable "service_plan_id" {
  type        = string
  description = "ID du Service Plan pour héberger la WebApp"
}

variable "https_only" {
  type        = bool
  description = "Should the Linux Web App require HTTPS connections."
  default     = true
}

variable "identity_type" {
  type        = string
  description = "Type identité à activer sur la ressource ('UserAssigned' et 'SystemAssigned' sont les eules valeurs autorisées)"
  default     = "SystemAssigned"
}

variable "user_assigned_identity_id" {
  type        = string
  description = "ID de l'UAI"
  default     = null
}

variable "client_affinity_enabled" {
  type        = bool
  description = "Should Client Affinity be enabled?"
  default     = false
}

variable "virtual_network_subnet_id" {
  type        = string
  description = "ID du subnet utilisé pour le VNET integration"
  default     = null
}

variable "outbound_config_routed_internet_traffic" {
  type        = bool
  description = "Should all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied ?"
  default     = false
}


variable "tags" {
  type        = map(string)
  description = "Map de tags"
  default     = {}
}

variable "public_network_access_enabled" {
  type        = bool
  description = "Autoriser l'accès public ?"
  default     = false
}

variable "private_endpoint_subnet_name" {
  type        = string
  description = "Subnet ou sera déployé le private endpoint"
  default     = null
}

variable "private_endpoint_virtual_network_name" {
  type        = string
  description = "VNET ou sera déployé le private endpoint"
  default     = null
}

variable "virtual_network_resource_group_name" {
  type        = string
  description = "Nom du resource group du réseau virtuel (VNET) ou sera créé le private endpoint, obligatoire si le storage account a un private endpoint"
  default     = null
}

variable "network_rules_default_action" {
  type        = string
  description = "Specifies the default action of allow or deny when no other rules match"
  default     = "Deny"
}


variable "network_rules_allowed_ips" {
  type = list(object({
    priority    = number
    action      = string
    name        = string
    description = string
    ipAddress   = string
  }))
  description = "List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are allowed. /31 CIDRs, /32 CIDRs, and Private IP address ranges (as defined in RFC 1918), are not allowed."
  default     = null
}

variable "metric_category" {
  type        = string
  description = "The name of a Diagnostic Metric Category for this Resource"
  default     = "AllMetrics"
}

variable "metric_enabled" {
  type        = bool
  default     = false
  description = "Is this Diagnostic Metric enabled?"
}

variable "environment" {
  type        = string
  description = "Environnement de déploiement du key vault"
}

variable "enable_logs_analytics" {
  type        = bool
  description = "Activer ou non les log analytics (permet une meilleurs analyse des évènements)"
  default     = false
}

variable "workspace_id" {
  type        = string
  description = "ID du Log Analytics Workspace"
  default     = null
}

variable "stack_name" {
  type        = string
  description = "Nom du stack utilisé, peut être DOTNETCORE, PHP, NODE, PYTHON, JAVA"
  default     = null
}

variable "stack_version" {
  type        = string
  description = "Version de la stack utilisée"
  default     = null
}

variable "health_check_path" {
  type        = string
  description = "health_check_path"
  default     = null
}

variable "create_private_endpoint" {
  type        = bool
  description = <<DESCRIPTION
  Paramètre utilisé si nous voulons forcer la création d'un private endpoint.
  Dans ce cas la variable "public_network_access_enabled" sera bypassée pour la création de la ressource "Private endpoint". Mais aura
  quand même un impact sur l'accès public de l'api app service.
  DESCRIPTION

  default = false
}