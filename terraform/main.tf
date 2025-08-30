/* settings including the providers
    providers are downloaded from here: https://registry.terraform.io/?product_intent=terraform
    source: https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs
*/

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1" // optional params, but recommeded to use exact version. If not added, most recient version will be used
    }
  }
}

// provider is a plugin that Terraform uses to create and manage your resources.
// You can use multiple provider blocks in your Terraform configuration to manage resources from different providers
provider "docker" {}

/* Resource block defines the different component of the infrastructure
 Each resource block is identified by its type and name. The prefix of the type matches with the provider. 
 type: docker_image // name: nginx
 In this case "docker_image" matches with docker provider.
 Resource type and resource name form a unique ID for the resource. Example: docker_image.nginx.
 To see all the arguments for resources: https://developer.hashicorp.com/terraform/language/providers
*/

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "tutorial"
  ports {
    internal = 80
    external = 8000
  }
}
