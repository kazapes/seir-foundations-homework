VPC Homework


NETWORK ARCHITECTURE — Cassiem Davids
Designed for region: us-east-1
Availability Zones:  us-east-1a, us-east-1b, us-east-1c

VPC
  Name:        balerica-vpc
  CIDR:        10.20.0.0/16

Public Subnet
A: 10.175.1.0/24
B: 10.175.2.0/24
C: 10.175.3.0/24


Private Subnet 1
A: 10.175.11.0/24
B: 10.175.12.0/24
C: 10.175.13.0/24

Private Subnet 2
A: 10.175.21.0/24
B: 10.175.22.0/24
C: 10.175.23.0/24


WHY I DESIGNED IT THIS WAY
(at least 5 sentences)

1. The /16 in 10.175.0.0/16 means the first two octets (10.175) are fixed, which gives the VPC 65,536 addresses, far more than six subnets need, so new tiers or AZs can be added later without renumbering.
2. Each /24 subnet fixes the first three octets, so only the last octet changes and the subnet holds 256 addresses (.0 to .255).
3. AWS reserves 5 addresses in every subnet (.0 network, .1 VPC router, .2 DNS, .3 future use, .255 broadcast), leaving 251 usable addresses, .4 through .254.
4. The third octet tells you the tier: a single digit (1, 2) is public, the teens (11, 12) are the private app tier, and the twenties (21, 22) are the private data tier.
5. The last digit of the third octet tells you the AZ (1 = us-east-1a, 2 = us-east-1b), so 10.175.12.40 is an app server in us-east-1b
 



