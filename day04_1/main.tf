terraform{
    required_providers {
        local={
            source="hashicorp/local"
            version="~>2.5"
        }
    }
}
provider "local"{}
locals{
    enabled_service={
        for name, config in var.services:
        name=>config if config.enabled
    }
}
module "service_config" {
    source="./modules/config"
    for_each=local.enabled_service
    project=var.project_name
    

}