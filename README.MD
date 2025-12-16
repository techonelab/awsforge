## this repo will serve as an open source boilerplate for hosting the lower environment for any app of your choice to deploy. stay tuned for more updates to come.
##
##  m(^_-)m

## requirements
- terraform
- terragrunt
- awscli
- aws account with correct permission
- create separate ssh key pair in aws manually for ec2 provisioning if desired to use ec2 or traditional cluster of VMs (old but still gold).

```
├── core
│   ├── common # this is where the common components will be defined such as vpc, root/parent hcl
│   ├── dev
│   └── stg
└── module # this is where the modules are sitting 
    ├── eks
    ├── loadbalancer
    ├── vpc
    └── etc
```