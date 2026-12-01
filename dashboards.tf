resource "dynatrace_json_dashboard" "signin-signup" {
  contents = file("${path.module}/dashboards/signin-signup.json")
}

resource "dynatrace_dashboard_sharing" "signin-signup" {
  dashboard_id = dynatrace_json_dashboard.signin-signup.id

  enabled = true

  permissions {
    permission {
      level = "VIEW"
      type  = "ALL"
    }
    permission {
      id    = data.dynatrace_iam_group.all.id
      level = "VIEW"
      type  = "GROUP"
    }
  }
}

module "service_dashboard_tsd" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "technical-service-desk/service-health-overview-tsd.json"
}

module "mi_data_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "mi-data.json"
}

module "fms_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "fms-monitoring.json"
}

module "slo_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "technical-service-desk/slos.json"
}

module "ls_lambda_errors" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "technical-service-desk/ls-operations-lambda-errors.json"
}

module "dns_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "technical-service-desk/dns.json"
}

module "rp_monitoring" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "technical-service-desk/rp-monitoring.json"
}

module "reference_pipeline_status" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "platform-sre/reference_pipeline_status.json"
}

resource "dynatrace_json_dashboard" "team-idc-app" {
  contents = templatefile("${path.module}/dashboards/platform-sre/team-idc-app.tftpl",
  { team_account_id = var.team_account_id })
}

resource "dynatrace_dashboard_sharing" "team-idc-app" {
  dashboard_id = dynatrace_json_dashboard.team-idc-app.id

  enabled = true

  permissions {
    permission {
      level = "VIEW"
      type  = "ALL"
    }
    permission {
      id    = data.dynatrace_iam_group.all.id
      level = "VIEW"
      type  = "GROUP"
    }
  }
}

module "txma-esp-capacity-mgmt-production" {
  source = "./modules/dashboard"
  path   = "txma/txma-esp-capacity-mgmt-production.json"
}

module "txma-app-health-production" {
  source = "./modules/dashboard"
  path   = "txma/txma-app-health-production.json"
}

module "txma-esp-nfrs-production" {
  source = "./modules/dashboard"
  path   = "txma/txma-esp-nfrs-production.json"
}

module "account-interventions-service" {
  source = "./modules/dashboard"
  path   = "account-interventions-service/account_interventions_service_dashboard.json"
}

module "encrypted-vc-storage" {
  source = "./modules/dashboard"
  path   = "encrypted-vc-storage/encrypted_vc_storage_dashboard.json"
}

resource "dynatrace_json_dashboard" "aws_service_quotas" {
  contents = file("${path.module}/dashboards/aws_service_quotas.json")
}

resource "dynatrace_dashboard_sharing" "aws_service_quotas" {
  dashboard_id = dynatrace_json_dashboard.aws_service_quotas.id

  enabled = true

  permissions {
    permission {
      level = "VIEW"
      type  = "ALL"
    }
    permission {
      id    = data.dynatrace_iam_group.all.id
      level = "VIEW"
      type  = "GROUP"
    }
  }
}

### Authentication ###

module "di_auth_check_experian_build_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-check-experian"

  authentication_account_id = "058264536367"
  api_account_id            = "761723964695"
  check_account_id          = "851725166715"
  application_environment   = "build"
}

module "di_auth_check_experian_staging_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-check-experian"

  authentication_account_id = "851725205974"
  api_account_id            = "758531536632"
  check_account_id          = "891377189576"
  application_environment   = "staging"
}

module "di_auth_check_experian_integration_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-check-experian"

  authentication_account_id = "211125600642"
  api_account_id            = "761723964695"
  check_account_id          = "211125427676"
  application_environment   = "integration"
}

module "di_auth_check_experian_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-check-experian"

  authentication_account_id = "211125303002"
  api_account_id            = "172348255554"
  check_account_id          = "637423504848"
  application_environment   = "production"
}

module "di_auth_ticf_staging_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-ticf"

  application_environment = "staging"
}
module "di_auth_ticf_integration_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-ticf"

  application_environment = "integration"
}
module "di_auth_ticf_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-ticf"

  application_environment = "production"
}

module "di_auth_notifications_staging_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-notifications"

  application_environment = "staging"
  account_id              = "758531536632"
  account_id_new          = "851725205974"
}

module "di_auth_notifications_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-notifications"

  application_environment = "production"
  account_id              = "172348255554"
  account_id_new          = "211125303002"
}

module "authentication_services" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "authentication/authentication_services.json"
}

### Authentication - Phone Number Aggregate Statistics ###

module "di_auth_phone_numbers_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-phone-numbers"

  application_environment = "production"
  account_id              = "172348255554"
}

### Authentication - International Phone Number Aggregate Statistics ###

module "di_auth_international_phone_numbers_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-international-phone-numbers"

  application_environment = "production"
  old_account_id          = "172348255554"
  account_id              = "211125303002"
}

### Authentication - Account Management ###

module "di_auth_account_management_staging_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "authentication/account-management/authentication-account-management-staging.json"
}

module "di_auth_account_management_integration_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "authentication/account-management/authentication-account-management-integration.json"
}

module "di_auth_account_management_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "authentication/account-management/authentication-account-management-production.json"
}

### Authentication - Passkeys ###

module "di_auth_passkeys_staging_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-passkeys"

  application_environment = "staging"
  account_id              = "851725205974"
}

module "di_auth_passkeys_integration_dashboard" {
  count  = local.is_production ? 0 : 1
  source = "./dashboards/authentication/di-auth-passkeys"

  application_environment = "integration"
  account_id              = "211125600642"
}

module "di_auth_passkeys_production_dashboard" {
  count  = local.is_production ? 1 : 0
  source = "./dashboards/authentication/di-auth-passkeys"

  application_environment = "production"
  account_id              = "211125303002"
}


### Core ###

module "core_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "core/lambda-metrics.json"
}

module "core_services_overview_dashboard" {
  source = "./modules/dashboard"
  path   = "core/services-overview.json"
}

module "core_nfrs_dashboard" {
  source = "./modules/dashboard"
  path   = "core/nfrs.json"
}

module "core_pipelines_overview_dashboard" {
  source = "./modules/dashboard"
  path   = "core/pipelines-overview.json"
}

module "core_apigw_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "core/apigw-metrics.json"
}
module "core_sqs_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "core/sqs-metrics.json"
}

module "core_traffic_dashboard" {
  source = "./modules/dashboard"
  path   = "core/traffic.json"
}

module "core_product_level_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "core/product-level-metrics.json"
}

module "core_journeys_per_second_dashboard" {
  source = "./modules/dashboard"
  path   = "core/journeys-per-second-metrics.json"
}

### SPOT ###

module "spot_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/lambda-metrics.json"
}
module "spot_key_rotations_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/key-rotation-dashboard.json"
}
module "spot_cimit_apigateway_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/cimit-api-gateway.json"
}
module "spot_performance_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/spot-performance-metrics.json"
}
module "cimit_performance_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/cimit-performance-metrics.json"
}
module "cimit_ci_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/cimit-ci-metrics.json"
}
module "sis_performance_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "spot/sis-performance-metrics.json"
}

### Kiwi ###

# Cross-service
module "kiwi_apigw_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/apigw-metrics.json"
}
module "kiwi_ecs_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/ecs-metrics.json"
}
module "kiwi_sqs_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/sqs-metrics.json"
}

module "kiwi_traffic_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/traffic-metrics.json"
}
module "kiwi_services_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/services.json"
}

# CIC CRI
module "cic_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/cic-cri.json"
}

module "cic_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/cic-lambda-metrics.json"
}

# F2F CRI
module "f2f_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/f2f-cri.json"
}

module "f2f_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/f2f-lambda-metrics.json"
}

# IPVReturn CRI
module "ipr_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/ipr-cri.json"
}

module "ipr_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/ipr-lambda-metrics.json"
}

# BAV CRI
module "bav_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/bav-cri.json"
}

module "bav_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "kiwi/bav-lambda-metrics.json"
}


### Lime ###

# Cross-service
module "lime_apigw_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/apigw-metrics.json"
}

module "lime_ecs_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/ecs-metrics.json"
}

module "lime_services_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/services.json"
}

# Driving Licence CRI
module "dl_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/dl-lambda-metrics.json"
}

# Fraud CRI
module "fraud_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/fraud-cri.json"
}
module "fraud_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/fraud-lambda-metrics.json"
}

# Passport CRI
module "passport_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/passport-cri.json"
}
module "passport_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "lime/passport-lambda-metrics.json"
}

### Orange ###
# multi-account boards
module "accountmanagement_slas_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/accountmanagement-slas-Orange.json"
}

module "apigw_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/apigw-metrics.json"
}

module "ecs_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/ecs-metrics.json"
}

module "services_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/services.json"
}

# Address CRI
module "address_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/address-cri.json"
}
module "address_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/address-lambda-metrics.json"
}

# check_hmrc CRI
module "check_hmrc_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/check-hmrc-cri.json"
}
module "check_hmrc_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/check-hmrc-lambda-metrics.json"
}
module "otg_step_function_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/orange-otg-step-function.json"
}

# Experian kbv CRI
module "experian_kbv_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/experian-kbv-cri.json"
}
module "experian_kbv_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/experian-kbv-lambda-metrics.json"
}

# otg CRI
module "otg_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/otg-cri.json"
}
module "otg_lambda_metrics_dashboard" {
  source = "./modules/dashboard"
  path   = "orange/otg-lambda-metrics.json"
}

### Orchestration ###
module "orch_ais_production" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "orchestration/account-interventions-prod.json"
}
module "orch_ais_staging" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "orchestration/account-interventions-staging.json"
}
module "orch_ais_integration" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "orchestration/account-interventions-integration.json"
}

module "orch_authentication" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "orchestration/authentication.json"
}

module "orch_oidc_api_gateway_statistics" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "orchestration/oidc-api-gateway-statistics.json"
}

module "orch_dcmaw_journeys" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "orchestration/dcmaw-journeys.json"
}

module "orch_general_non_prod" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "orchestration/general_non_prod.json"
}

module "orch_general_prod" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "orchestration/general_prod.json"
}

# Authentication
module "auth_ais_production" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "authentication/account-interventions-prod.json"
}
module "auth_ais_staging" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "authentication/account-interventions-staging.json"
}
module "aith_ais_integration" {
  count  = local.is_production ? 0 : 1
  source = "./modules/dashboard"
  path   = "authentication/account-interventions-integration.json"
}

### SLA ###
module "core_sla_dashboard" {
  source = "./modules/dashboard"
  path   = "service-level-agreements/core.json"
}

module "kiwi_sla_dashboard" {
  source = "./modules/dashboard"
  path   = "service-level-agreements/kiwi.json"
}

module "lime_sla_dashboard" {
  source = "./modules/dashboard"
  path   = "service-level-agreements/lime.json"
}

module "orange_sla_dashboard" {
  source = "./modules/dashboard"
  path   = "service-level-agreements/orange.json"
}


### Capacity & Performance Dashboards ###

module "performance_application" {
  source = "./modules/dashboard"
  path   = "capacity/application-performance-review.json"
}

module "critical_conformance" {
  source = "./modules/dashboard"
  path   = "capacity/critical-conformance.json"
}

module "pab_conformance" {
  source = "./modules/dashboard"
  path   = "capacity/pab-conformance.json"
}


module "auth_performance_application" {
  count  = local.is_production ? 0 : 1 # Only create in non_production
  source = "./modules/dashboard"
  path   = "capacity/Auth-application-performance.json"
}

### Scaling Dashboards ###

module "demo_node_app_build" {
  count  = local.is_production ? 0 : 1 # Only create in non_production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "node-app-ContainerService-ozXYrbF86Fau"
  apigwid      = "dcbmiq3klk"
}

### Stub Scaling

module "passport_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "core-passport-stub-CoreStubService-OQga5wr8l08P"
  apigwid      = "ekid21luu0"
}

module "dcmaw_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "cri-dcmaw-stub-CriStubService-lFQleVoOY3SX"
  apigwid      = "b8p08dkt2j"
}

module "orch_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "orch-stub-OrchStubService-ibeo6HZg8a9g"
  apigwid      = "auybpw27y5"
}

module "address_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "cri-address-stub-CriStubService-3GpRVbVN6m7K"
  apigwid      = "d0ky0q5yq2"
}

module "fraud_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "cri-fraud-stub-CriStubService-ESpRNDAsyqvZ"
  apigwid      = "1pl6grmhn1"
}

module "kbv_stub_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./dashboards/scaling/ecs_scaling"

  service_name = "cri-experian-kbv-stub-CriStubService-VwQhOjgKSAFO"
  apigwid      = "tt0fh9pg4h"
}







### Signal Exchange ###

module "signal_exchange_production_dashboard" {
  source = "./modules/dashboard"
  path   = "signal-exchange/signal-exchange-production-dashboard.json"
}

### DAP ###

module "dap_dashboard" {
  source = "./modules/dashboard"
  path   = "dap/data-and-analytics-prod.json"
}

### DevPlatform ###

module "pipelines_dora_dashboard" {
  source = "./modules/dashboard"
  path   = "dev-platform/pipelines_dora_metrics_dashboard.json"
}

### ID Check ###

module "standard_metrics_dashboard" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/standard-metrics.json"
}

module "deployment_metrics_dashboard" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/deployment-metrics.json"
}

module "service_quotas_dashboard" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/service-quotas.json"
}

module "dcmaw_backend_completion_rate" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/dcmaw-backend-completion-rate.json"
}

module "dcmaw_backend_api_gateway" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/dcmaw-backend-api-gateway.json"
}

module "dcmaw_backend_lambda" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/dcmaw-backend-lambda.json"
}

module "dcmaw_frontend_api_gateway" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/dcmaw-frontend-api-gateway.json"
}

module "async_backend_completion_rate" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/async-backend-completion-rate.json"
}

module "async_backend_api_gateway" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/async-backend-api-gateway.json"
}

module "async_backend_lambda" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "id-check/async-backend-lambda.json"
}

### MOBILE PLATFORM ###

module "mobile-platform" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "mobile-platform/mobile-platform.json"
}

module "mobile_platform_behaviours" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "mobile-platform/mobile-platform-behaviours.json"
}

module "sts" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "mobile-platform/sts.json"
}
module "wallet" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "wallet/wallet.json"
}

### Status List ###

module "crs_backend_api_gateway" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "crs/crs-backend-api-gateway.json"
}

module "crs_backend_business_metrics" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "crs/crs-backend-business-metrics.json"
}

module "crs_backend_custom_metrics" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "crs/crs-backend-custom-metrics.json"
}

module "crs_backend_lambda" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "crs/crs-backend-lambda.json"
}

module "crs_backend_publishing_pipe" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "crs/crs-backend-publishing-pipe.json"
}

### STS ###

module "sts_metrics" {
  count  = local.is_production ? 1 : 0
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/sts-metrics.json"
}

module "sts_standard_metrics_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/standard-metrics-prod.json"
}

module "sts_deployments_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/deployments-prod.json"
}

module "sts_service_quotas_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/service-quotas-prod.json"
}

module "sts_lambdas_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/lambdas-prod.json"
}

module "sts_tps_prod" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "mobile-platform/sts/tps-prod.json"
}

module "home_summary_dahsboard" {
  source = "./modules/dashboard"
  path   = "home/home-summary-dashboard.json"
}

module "amc_dashboard" {
  count  = local.is_production ? 1 : 0 # Only create in production
  source = "./modules/dashboard"
  path   = "home/amc-dashboard.json"
}
