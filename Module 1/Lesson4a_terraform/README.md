
# SEIR Foundations — Module 1, Lesson 4A

## Catch Up, Then Terraform It

**Student:** Cassiem Davids
**Course:** SEIR Foundations
**Week:** 8
**Topic:** Terraform Foundations
**Status:** In Progress

---

## 1. Purpose

The purpose of this assignment is to complete all outstanding
Week 7 homework and deploy an AWS VPC using Terraform.

## 2. Week 7 — Catch-Up Checklist

- [ ] Reading and videos
- [ ] Maarek Section 27 quiz
- [ ] Network architecture
- [ ] Public subnet A
- [ ] Public subnet B
- [ ] Public subnet C
- [ ] Cisco Binary Game
- [ ] Subnetting practice — 20 questions
- [ ] BAM_7.1 — Python subnetting verification
- [ ] BAM_7.2 — Jira backlog
- [ ] BAM_7.3 — Change request and classmate review
- [ ] BAM_7.4 — Private tiers and resource map
- [ ] BAM_7.5 — Teardown ticket
- [ ] BAM_7.6 — Jira backlog with Python
- [ ] BAM_7.7 — VPC runbook Steps 0–3


## 3. Terraform Prerequisite Check

**Required screenshot:** `screenshots/tf_prereq_check.jpg`

- [x] AWS CLI installed
- [x] AWS CLI configured
- [x] AWS authentication successful
- [x] Terraform installed
- [x] TheoWAF directory verified
- [x] Terraform .gitignore downloaded

| Component | Version / Status |
|---|---|
| Terraform | 1.17.3 |
| AWS CLI | 2.43.3 |
| Git | 2.56.1.windows.2 |
| AWS Region | us-east-1 |
| Authentication | Successful |
| Prerequisite Script | Passed |

## 4. Terraform Class Lab

### Required Configuration

| Component | Value |
|---|---|
| Project | Balerica |
| Provider | hashicorp/aws |
| Provider version constraint | ~> 3.0 |
| Region | us-east-1 |
| VPC name | kazapes-balerica-vpc |
| Terraform resource | aws_vpc.kazapes-balerica-vpc |
| CIDR | 10.175.0.0/16 |
| Service | application1 |
| Owner | Chewbacca |
| Planet | Mustafar |
| Remote backend | AWS S3 |

### Engineering Approach

I continued building my existing Balerica infrastructure from
Week 7 instead of creating a duplicate VPC.

I reused the existing Terraform configuration and S3 remote
backend to maintain consistency across weekly assignments.

AWS automatically creates a main route table, default security
group, default network ACL, and DHCP options when creating a VPC.

Additional custom route tables were not required for this week's
assignment. Internet connectivity was not configured or tested.

### Terraform Configuration Files

| File | Purpose |
|---|---|
| 0-Auth.tf | AWS provider configuration |
| 1-VPC.tf | Virtual Private Cloud |
| 2-subnets.tf | Public-named and private-named subnets |
| 3-IGW.tf | Internet gateway |
| 4-NAT.tf | NAT gateway and Elastic IP |
| A-backend.tf | S3 remote state configuration |
| outputs.tf | Terraform output values |

### Terraform Commands

- [x] terraform init
- [x] terraform fmt
- [x] terraform validate
- [x] terraform plan
- [x] terraform apply
- [x] terraform state list
- [x] terraform state show aws_vpc.kazapes-balerica-vpc

### Terraform Deployment Results

| Resource | Quantity | Status |
|---|---|---|
| VPC | 1 | Created |
| Public-named subnets | 3 | Created |
| Private-named subnets | 3 | Created |
| Internet gateway | 1 | Created |
| NAT gateway | 1 | Created |
| Elastic IP | 1 | Created |
| **Total** | **10** | **Successful** |

### Subnet Architecture

| Subnet | Availability Zone | CIDR |
|---|---|---|
| Public A | us-east-1a | 10.175.1.0/24 |
| Public B | us-east-1b | 10.175.2.0/24 |
| Public C | us-east-1c | 10.175.3.0/24 |
| Private A | us-east-1a | 10.175.11.0/24 |
| Private B | us-east-1b | 10.175.12.0/24 |
| Private C | us-east-1c | 10.175.13.0/24 |

## 5. Terraform Build Evidence

| Date (local) | Time zone | Region | VPC ID | CIDR | Terraform version | AWS provider version | Apply result | Screenshots |
|---|---|---|---|---|---|---|---|---|
| 2026-12-19 | America/New_York | us-east-1 | vpc-09f4a59d8043716c9 | 10.175.0.0/16 | 1.17.3 | Pending verification | 10 added, 0 changed, 0 destroyed | tf_apply.jpg, tf_vpc_console.jpg |

### Terraform Apply Output

```text
Apply complete! Resources: 10 added, 0 changed, 0 destroyed.

Outputs:

vpc_cidr = "10.175.0.0/16"
vpc_id = "vpc-09f4a59d8043716c9"
```

### Terraform State Verification

```text
aws_eip.kazapes-balerica-nat
aws_internet_gateway.kazapes-balerica-igw
aws_nat_gateway.kazapes-balerica-nat
aws_subnet.private-us-east-1a
aws_subnet.private-us-east-1b
aws_subnet.private-us-east-1c
aws_subnet.public-us-east-1a
aws_subnet.public-us-east-1b
aws_subnet.public-us-east-1c
aws_vpc.kazapes-balerica-vpc
```

### AWS Automatically Created Resources

| Resource | Status |
|---|---|
| Main route table | Created automatically |
| Default security group | Created automatically |
| Default network ACL | Created automatically |
| DHCP options | Assigned automatically |

### Screenshots

#### Terraform Prerequisite Check

![Terraform Prerequisite Check](screenshots/tf_prereq_check.jpg)

#### Terraform Apply

![Terraform Apply](screenshots/tf_apply.jpg)

#### AWS VPC Console

![AWS VPC Console](screenshots/tf_vpc_console.jpg)

## 6. Required Evidence Table

| What Terraform did | lesson4a_notes.md | Yes |

### Week 7 items I finished this week

I reviewed and reused my existing Balerica infrastructure,
including the VPC, six subnets, internet gateway, NAT gateway,
Elastic IP, and S3 remote backend.

I continued developing the same infrastructure instead of
duplicating resources for each weekly assignment.

### Did the prerequisite script pass on the first try?

The prerequisite script completed successfully.

Terraform, AWS CLI, Git, and AWS authentication were verified.

First-attempt status: Pending confirmation.

### My VPC ID from Terraform

`vpc-09f4a59d8043716c9`

### My VPC CIDR

`10.175.0.0/16`

### My NAT Gateway ID

`nat-022e4a939421f9d85`

## 7. Optional Extra Credit

| Item | Requirement | Screenshot | Done? |
|---|---|---|---|
| BAM_8.1 | Build, verify and destroy a separate practice VPC | screenshots/BAM_8.1.jpg | No |


## 8. Security Checklist

- [ ] No AWS access keys exposed
- [ ] No AWS secret keys exposed
- [ ] AWS account number and ARN blurred
- [ ] No Terraform state files uploaded
- [ ] No .terraform directory uploaded
- [ ] No .tfvars files uploaded
- [x] Class VPC and its state preserved

### AWS Cost Awareness

The NAT gateway and public IPv4 address may generate recurring
AWS charges even when no applications are running.

AWS resource costs should be monitored throughout the project.

## 9. Definition of Done

- [ ] All Week 7 assignments completed
- [ ] All required screenshots uploaded
- [x] Terraform VPC successfully deployed
- [ ] VPC ID matches Terraform and AWS console
- [ ] Evidence tables completed
- [ ] Personal notes completed
- [ ] Security checklist completed
- [ ] Homework committed and pushed to main
- [x] Personal notes completed
