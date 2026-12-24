## BAM

### BAM 7.1 — Python Network Validation

**Student:** Cassiem M. Davids
**Date:** December 19, 2026
**Time Zone:** America/New_York
**Region:** us-east-1
**VPC:** kazapes-balerica-vpc
**VPC CIDR:** 10.175.0.0/16
**Python Version:** 3.15.3
**Script:** check_my_vpc.py
**Status:** Completed

### Objective

The objective of this exercise was to validate my existing
Balerica network architecture using Python before provisioning
additional AWS resources.

I reused my Week 7 network architecture instead of designing
another VPC.

### Manual Subnet Calculations

| Calculation | Public Subnet A | Private Subnet 1A |
|---|---|---|
| CIDR | 10.175.1.0/24 | 10.175.11.0/24 |
| Subnet mask | 255.255.255.0 | 255.255.255.0 |
| Host bits | 32 - 24 = 8 | 32 - 24 = 8 |
| Total addresses | 2^8 = 256 | 2^8 = 256 |
| AWS reserved addresses | 5 | 5 |
| AWS usable addresses | 256 - 5 = 251 | 256 - 5 = 251 |
| First usable IP | 10.175.1.4 | 10.175.11.4 |
| Last usable IP | 10.175.1.254 | 10.175.11.254 |

The Python validation results agreed with the subnet
calculations reviewed before running the script.

### Validation Results

| Component | Result |
|---|---|
| Public subnets | 3 |
| Private subnets | 6 |
| Total planned subnets | 9 |
| Total subnet addresses | 2,304 |
| AWS reserved addresses | 45 |
| Total AWS usable addresses | 2,259 |
| Overlapping subnets after correction | 0 |
| Final validation | PLAN OK |

### Intentional Overlap Test

I intentionally changed private2-c from 10.175.23.0/24
to 10.175.22.0/24 to test whether Python could detect
overlapping subnets.

The script returned the following error:

    PLAN FAILED:
     - private2-b 10.175.22.0/24 OVERLAPS private2-c 10.175.22.0/24

This error confirmed that the script successfully detected
the duplicate subnet address range.

### Resolution

I restored private2-c to its correct CIDR of 10.175.23.0/24
and ran the Python validation script again.

The final result was PLAN OK.

### What I Learned

I learned how Python can validate network addressing before
infrastructure is deployed. I understand that two subnets
cannot have overlapping CIDR ranges within the same VPC.
Each /24 subnet contains 256 IP addresses, but AWS reserves
five, leaving 251 usable addresses.

Using Python to validate network designs can reduce
configuration errors before deployment. This exercise
also demonstrated how network validation can support
Terraform and infrastructure automation.

### Infrastructure Preservation

This exercise was performed locally using Git Bash and Python.

No AWS resources were created, modified or destroyed.
My existing Balerica Terraform infrastructure and S3
remote state were preserved.

The nine subnets represent the complete network design.
Six subnets are currently deployed in my Terraform environment.

### Evidence

![BAM 7.1 - Python Network Validation](screenshots/BAM_7.1.jpg)


## BAM 7.2 — Jira Network Infrastructure Backlog

### Project Information

- Student: Cassiem Davids
- Jira Space: SEIR-Net_CassiemDavids
- Project Key: SNC
- Template: Scrum
- Estimation: Story Points
- AWS Region: us-east-1
- VPC: kazapes-balerica-vpc
- VPC CIDR: 10.175.0.0/16

### Jira Work Items

| Key | Type | Summary | Story Points |
|---|---|---|---:|
| SNC-1 | Epic | Build Balerica Network | N/A |
| SNC-2 | Story | Public subnet infrastructure | 3 |
| SNC-3 | Story | Private application subnet infrastructure | 3 |
| SNC-4 | Story | Isolated database subnet infrastructure | 3 |
| SNC-6 | Task | [Shared] Create Balerica VPC | 2 |
| SNC-7 | Task | [Shared] Create and attach Internet Gateway | 2 |
| SNC-8 | Task | [Public] Configure public route table | 2 |
| SNC-9 | Task | [Private2] Configure database route table | 2 |
| SNC-10 | Task | [Public] Create subnet A — 10.175.1.0/24 | 1 |
| SNC-11 | Task | [Public] Create subnet B — 10.175.2.0/24 | 1 |
| SNC-12 | Task | [Public] Create subnet C — 10.175.3.0/24 | 1 |
| SNC-13 | Task | [Private1] Create subnet A — 10.175.11.0/24 | 1 |
| SNC-14 | Task | [Private1] Create subnet B — 10.175.12.0/24 | 1 |
| SNC-15 | Task | [Private1] Create subnet C — 10.175.13.0/24 | 1 |
| SNC-16 | Task | [Private2] Create subnet A — 10.175.21.0/24 | 1 |
| SNC-17 | Task | [Private2] Create subnet B — 10.175.22.0/24 | 1 |
| SNC-18 | Task | [Private2] Create subnet C — 10.175.23.0/24 | 1 |
| SNC-19 | Task | [Private1] Configure application route table | 2 |
| | | Total Story Points | 28 |

### Backlog Summary

- 1 Epic
- 3 User Stories
- 14 Infrastructure Tasks
- 17 Backlog Items
- 28 Total Story Points
- All Stories and Tasks linked to Epic SNC-1.
- All work items assigned to Cassiem Davids.
- Sprint not started.

### Lessons Learned

I learned how to organize AWS network infrastructure
requirements using Jira. I divided the network into
public, private application, and private database tiers.

I learned how Epics, Stories, Tasks, and story points
help engineers organize infrastructure projects,
estimate effort, and track dependencies.

The Jira backlog represents the planned network
architecture. Deployment and infrastructure validation
are separate activities.

### Screenshot Evidence

#### BAM 7.2a — Jira Backlog

![Jira Backlog](screenshots/BAM_7.2a.jpg)

#### BAM 7.2b — Subnet Task Details

![Subnet Task Details](screenshots/BAM_7.2b.jpg)

### Completion Status

BAM 7.2 — Jira backlog planning completed.


## BAM 7.6 — Plan as Code: Jira Automation

### Project Information

- Jira Space: SEIR-NetCode_CassiemDavids
- Project Key: SNCODE
- VPC CIDR: 10.175.0.0/16
- AWS Region: us-east-1
- Epic: SNCODE-1
- Tasks: SNCODE-2 through SNCODE-15
- Execution date: December 23, 2026
- Total work items created: 15

### Execution Results

| Test | Result |
|---|---|
| Python network validation | PLAN OK |
| Dry run | PASS |
| Jira API authentication | PASS |
| Epic creation | 1 |
| Task creation | 14 |
| JSON import record | Created |

### Question 1: Which subnet task is more accurate,
the manual task or the automated task, and why?

The automated task SNCODE-7 generates subnet
information directly from my validated Python
network plan. This reduces manual transcription
errors and provides consistent CIDR, subnet mask,
address counts and usable IP ranges.

However, my manual task SNC-10 provides more
complete implementation details because it includes
the specific Availability Zone, route table name
and story point estimate.

The automated approach is more repeatable, while
the manual task is currently more complete.

### Question 2: Where would I add Availability Zones
to the Python automation script?

I would modify the build_items() function.
I would map each subnet's A, B or C identifier to
its corresponding Availability Zone and include
that value in the generated subnet description.

### Question 3: Why does the script save the JSON
file after every ticket instead of at the end?

Saving after every ticket records the progress of
the automation. If the script fails halfway through,
the JSON file identifies which tickets were already
created successfully.

This helps prevent duplicate imports and supports
recovery after a partial failure.

### Security

Jira credentials are stored in a local .env file
excluded from Git staging. No API token is included
in the Python source code or homework evidence.

### Screenshot Evidence

![BAM 7.6 Jira Automation](screenshots/BAM_7.6.jpg)

### Completion

Successfully created one Epic and fourteen Tasks
using Python and the Jira REST API.

No AWS infrastructure was deployed.



## BAM 7.7 — Runbook Preparation

### Environment

- Operating system: Windows 11
- Shell: Bash (UCRT64)
- AWS CLI: 2.43.3
- Python: 3.14.10
- Bash: 5.3.20
- AWS region for planned deployment: us-east-1
- Verification date: December 23, 2026

### Verification Results

| Requirement | Result |
|---|---|
| Username and date | PASS |
| AWS CLI version 2 | PASS |
| AWS caller identity | PASS |
| Bash version 4 or newer | PASS |
| VPC automation script available | PASS |
| Bash syntax validation | SYNTAX OK |

### Lessons Learned

I verified my AWS command-line environment before
executing infrastructure automation.

The existing create_balerica_vpc.sh script passed
Bash syntax validation without being executed.

I identified that my CLI is using AWS root privileges.
I need to configure more restrictive credentials
before future infrastructure deployments.

No AWS infrastructure was created during this
verification.

### Screenshot Evidence

![BAM 7.7 Runbook Preparation](screenshots/BAM_7.7.jpg)
