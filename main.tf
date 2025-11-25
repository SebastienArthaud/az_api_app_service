locals {
  private_endpoint_name = "PEP-EUR-FR-${var.environment}-${upper(var.name)}"

  stack_version = "${var.stack_name}|${var.stack_version}"

}

resource "azapi_resource" "aas" {
  body = {
    kind = "api"
    properties = {
      clientAffinityEnabled     = var.client_affinity_enabled
      httpsOnly                 = var.https_only
      keyVaultReferenceIdentity = var.user_assigned_identity_id
      publicNetworkAccess       = var.public_network_access_enabled == true ? "Enabled" : "Disabled"
      serverFarmId              = var.service_plan_id
      siteConfig = {
        alwaysOn                            = true
        functionAppScaleLimit               = 0
        http20Enabled                       = false
        linuxFxVersion                      = local.stack_version
        minimumElasticInstanceCount         = 1
        numberOfWorkers                     = 1
        ipSecurityRestrictionsDefaultAction = var.network_rules_default_action
        ipSecurityRestrictions              = var.network_rules_allowed_ips
        healthCheckPath                     = var.health_check_path
      }
      virtualNetworkSubnetId = var.virtual_network_subnet_id
      vnetRouteAllEnabled    = var.outbound_config_routed_internet_traffic
    }
  }
  ignore_casing             = false
  ignore_missing_property   = true
  location                  = var.location
  name                      = var.name
  parent_id                 = data.azurerm_resource_group.rg.id
  schema_validation_enabled = true
  tags                      = var.tags
  type                      = "Microsoft.Web/sites@2024-04-01"
  dynamic "identity" {
    for_each = var.identity_type == "UserAssigned" ? toset([1]) : toset([])
    content {
      type         = var.identity_type
      identity_ids = [var.user_assigned_identity_id]
    }
  }
}


module "aas_private_endpoint" {
  count                               = var.public_network_access_enabled == false || var.create_private_endpoint == true ? 1 : 0
  source                              = "../azure_private_endpoint"
  private_endpoint_name               = local.private_endpoint_name
  subnet_name                         = var.private_endpoint_subnet_name
  virtual_network_name                = var.private_endpoint_virtual_network_name
  virtual_network_resource_group_name = var.virtual_network_resource_group_name
  resource_group_name                 = var.resource_group_name
  private_connection_resource_id      = azapi_resource.aas.id
  subresourceType                     = "sites"
}


resource "azurerm_monitor_diagnostic_setting" "aas" {
  count                      = var.enable_logs_analytics == true ? 1 : 0
  name                       = "diagnostic"
  target_resource_id         = azapi_resource.aas.id
  log_analytics_workspace_id = var.workspace_id

  depends_on = [azapi_resource.aas]

  metric {
    category = var.metric_category
    enabled  = var.metric_enabled
  }

  enabled_log {
    category = "AppServiceHTTPLogs"
  }
  enabled_log {
    category = "AppServiceConsoleLogs"
  }
  enabled_log {
    category = "AppServiceAppLogs"
  }
  enabled_log {
    category = "AppServiceAuditLogs"
  }
}