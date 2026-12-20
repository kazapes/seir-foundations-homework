
# Week 8 — Terraform Foundations

**Student:** Cassiem M. Davids  
**Date:** December 19, 2026  
**Project:** Balerica  
**Region:** us-east-1  

---

## 1. What I Learned

This week, I learned how to use Terraform to build and manage
AWS infrastructure through code instead of manually creating
every resource in the AWS Management Console.

Terraform allows engineers to automate infrastructure,
maintain consistency, reduce human error, and reuse
existing configurations.

This process is called Infrastructure as Code (IaC).

## 2. What Terraform Did

Terraform read my existing Balerica configuration files,
communicated with AWS through the AWS provider, and created
the infrastructure defined in my code.

Terraform also recorded the deployed resources in its state
file using an AWS S3 remote backend.

I successfully deployed 10 resources.

| Resource | Quantity |
|---|---:|
| Virtual Private Cloud | 1 |
| Public-named subnets | 3 |
| Private-named subnets | 3 |
| Internet gateway | 1 |
| NAT gateway | 1 |
| Elastic IP | 1 |
| Total | 10 |

## 3. Terraform Commands and Their Purpose

| Command | What I Learned |
|---|---|
| terraform version | Displays Terraform and installed provider versions. |
| terraform init | Initializes the working directory, backend, and providers. |
| terraform fmt | Formats Terraform configuration files. |
| terraform validate | Checks whether the configuration is valid. |
| terraform plan | Shows proposed infrastructure changes before deployment. |
| terraform apply | Executes the infrastructure deployment. |
| terraform state list | Lists resources managed by Terraform. |
| terraform state show | Displays detailed information about a managed resource. |
| terraform destroy | Removes infrastructure managed by the current configuration. |

I did not run terraform destroy against my Balerica
infrastructure because I intend to continue developing
this project in future lessons.

## 4. Terraform State and Remote Backend

Terraform state keeps track of the relationship between
my configuration files and the actual AWS resources.

I used an AWS S3 remote backend instead of relying only
on a local Terraform state file.

Benefits of remote state include:

- Centralized state storage.
- Improved collaboration.
- Infrastructure continuity.
- Reduced dependence on a single computer.

Terraform state may contain sensitive information.
It must not be uploaded to a public GitHub repository.

## 5. AWS Provider

The AWS provider allows Terraform to communicate with
AWS services through AWS APIs.

| Component | Value |
|---|---|
| Terraform version | 1.17.3 |
| AWS provider | hashicorp/aws |
| AWS provider version | 3.76.1 |
| Provider version constraint | ~> 3.0 |
| AWS CLI version | 2.43.3 |
| Operating system | windows_amd64 |
| AWS region | us-east-1 |

## 6. Balerica Network Architecture

| Component | Value |
|---|---|
| VPC name | kazapes-balerica-vpc |
| VPC CIDR | 10.175.0.0/16 |
| VPC ID | vpc-09f4a59d8043716c9 |
| NAT gateway ID | nat-022e4a939421f9d85 |
| Availability Zones | us-east-1a, us-east-1b, us-east-1c |
| Remote backend | AWS S3 |

### Subnet Allocation

| Subnet | CIDR |
|---|---|
| Public A | 10.175.1.0/24 |
| Public B | 10.175.2.0/24 |
| Public C | 10.175.3.0/24 |
| Private A | 10.175.11.0/24 |
| Private B | 10.175.12.0/24 |
| Private C | 10.175.13.0/24 |

## 7. AWS Automatically Created Resources

During the Terraform state verification, I learned that
AWS automatically creates or assigns certain resources
when a VPC is created.

These include:

- Main route table.
- Default security group.
- Default network ACL.
- DHCP options.

I learned that engineers should understand what AWS
provides automatically before creating additional resources.

Custom route tables were not necessary for the current
assignment. However, naming a subnet public or private
does not establish its routing behavior.

Internet connectivity has not been configured or tested
as part of this lesson.

## 8. Engineering Decisions and Problem Solving

Instead of creating another VPC using the instructor's
example configuration, I continued working with my
existing Balerica infrastructure.

I preserved my existing:

- VPC CIDR.
- Terraform configuration.
- Resource naming conventions.
- Subnet architecture.
- S3 remote backend.

I also identified that a parent .gitignore rule was
ignoring the entire terraform8 directory.

I corrected the rule so that appropriate project files
could be tracked while sensitive Terraform files and
saved execution plans remained excluded.

This exercise taught me that documentation should be
reviewed carefully and that engineers must understand
the purpose of a configuration before implementing it.

AI can assist with troubleshooting, but engineers must
evaluate its recommendations rather than blindly follow them.

## 9. Terraform Deployment Results

The Terraform deployment was successful.

| Action | Resources |
|---|---:|
| Added | 10 |
| Changed | 0 |
| Destroyed | 0 |

The NAT gateway completed creation after approximately
1 minute and 45 seconds.

I verified the deployed infrastructure using Terraform
state commands and the AWS Management Console.

## 10. Security Best Practices

I learned the importance of protecting AWS credentials
and Terraform state information.

The following should not be uploaded to GitHub:

- AWS access keys.
- AWS secret access keys.
- Sensitive Terraform state files.
- Terraform state backup files.
- The .terraform directory.
- Sensitive .tfvars files.
- Saved Terraform execution plans.

AWS account numbers and ARNs should be redacted from
homework screenshots according to the assignment requirements.

## 11. AWS Cost Awareness

Cloud resources can generate charges even when they
are not actively being used.

My NAT gateway and public IPv4 address can generate
recurring charges.

As a cloud engineer, I must monitor resource usage,
understand pricing, and avoid unnecessary infrastructure.

## 12. Application to My Senior Companion AI Project

My long-term goal is to develop an AWS-based AI Senior
Companion application.

Terraform will help me build the cloud infrastructure
required to support this application.

Future infrastructure may include:

- Amazon EC2.
- AWS Lambda.
- Amazon S3.
- Amazon DynamoDB.
- Amazon API Gateway.
- Amazon Bedrock.
- Amazon Polly.
- Amazon Transcribe.
- Amazon CloudWatch.
- AWS Identity and Access Management.

I intend to develop this infrastructure incrementally
as I learn additional AWS and DevOps technologies.

## 13. Personal Reflection

This lesson helped me understand that cloud engineering
is more than following instructions and deploying resources.

It requires critical thinking, troubleshooting, security
awareness, cost management, and understanding how
different AWS services work together.

I learned how to reuse existing infrastructure instead
of duplicating resources unnecessarily.

My goal is to understand why each resource is needed,
how it works, and how it contributes to the overall
architecture.

## 14. Conclusion

I successfully deployed and verified my Balerica
infrastructure using Terraform.

I will continue developing this project throughout
future lessons while applying Infrastructure as Code,
cloud security, automation, and DevOps best practices.
