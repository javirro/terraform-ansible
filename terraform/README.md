# Terraform

## Initialize directory

After creating the configuration file (.tf) the directory must be initialize. Initializing a configuration directory downloads and installs the providers defined in the configuration

```sh
terraform init
```

After running this command, the file *.terraform.lock.hcl* is generated. It defines what exact version of providers is used.


## Validating format and configuration

Format configuration file is important to keep readability and consistency in the file. Use the following command.

```sh
terraform fmt
```

Validate everything is correct in the configuration file using the following command.

```sh
terraform validate
```

## Create infraestructure

To create the infraestructure, run the following command.


```sh
terraform apply
```

Before it applies any changes, Terraform prints out the execution plan which describes the actions Terraform will take in order to change your infrastructure to match the configuration. Terraform will pause execution to request you an approval to continue with the execution.


## State

After applying configuration, terraform will write data in a fille called *terraform.tfstate*. The Terraform state file is the only way Terraform can track which resources it manages, and often contains sensitive information, so you must store your state file securely and restrict access to only trusted team members who need to manage your infrastructure.