# Homework

# 3. Required — Reading, videos, and practice
# SEIR Foundations — Module 1, Lab 4
## RFC 1918, Private IPv4 and Subnetting

Required background for Cloud Network Automation Scripting. Read the original standard: [RFC 1918 — Address Allocation for Private Internets](https://www.rfc-editor.org/rfc/rfc1918.html), February 1996. This guide is an instructional explanation, not a replacement for the RFC.

### Why private addresses exist

IPv4 uses 32 bits, giving 2^32 possible addresses. RFC 1918 reserves three blocks for private networks. Organizations can reuse these addresses without obtaining globally unique allocations. They are not globally routable on the public Internet; private networks can route them internally and across coordinated private connections. Private addressing alone is not encryption, authentication or a firewall. NAT is one way private hosts can access public services, but RFC 1918 does not require NAT for internal communication.

| CIDR | Inclusive range | Total addresses |
|---|---|---:|
| 10.0.0.0/8 | 10.0.0.0 – 10.255.255.255 | 16,777,216 |
| 172.16.0.0/12 | 172.16.0.0 – 172.31.255.255 | 1,048,576 |
| 192.168.0.0/16 | 192.168.0.0 – 192.168.255.255 | 65,536 |

Not all 172.x addresses are private. 172.32.0.1 is outside RFC 1918. Other special-use ranges exist (loopback, link-local, shared address space); they are not RFC 1918 blocks.

### Binary: no panic required

An octet contains eight bits. Their weights from left to right are 128, 64, 32, 16, 8, 4, 2, 1. Add the weights of the bits set to 1.

```text
Weights: 128 64 32 16  8  4  2  1
10:        0  0  0  0  1  0  1  0 = 8 + 2
20:        0  0  0  1  0  1  0  0 = 16 + 4
13:        0  0  0  0  1  1  0  1 = 8 + 4 + 1
47:        0  0  1  0  1  1  1  1 = 32 + 8 + 4 + 2 + 1
```

10.20.13.47 = `00001010.00010100.00001101.00101111`.

CIDR /24 means the first 24 bits are the network prefix, leaving 8 host bits. Its mask is `11111111.11111111.11111111.00000000` = 255.255.255.0. Bitwise AND of address and mask gives 10.20.13.0. Set all host bits to 1 for the last address, 10.20.13.255. AWS reserves that address even though VPC does not support broadcast.

| Prefix | Mask | Total addresses | AWS assignable per ordinary subnet |
|---|---|---:|---:|
| /16 | 255.255.0.0 | 65,536 | 65,531 |
| /20 | 255.255.240.0 | 4,096 | 4,091 |
| /24 | 255.255.255.0 | 256 | 251 |
| /26 | 255.255.255.192 | 64 | 59 |
| /28 | 255.255.255.240 | 16 | 11 |

Formula: total = 2^(32-prefix). AWS normally reserves five IPv4 addresses per subnet, not per VPC. In 10.20.13.0/24: .0 network, .1 router, .2 reserved for DNS, .3 future use, .255 last address. Assignable range .4–.254. The actual Amazon DNS resolver uses the primary VPC CIDR base plus two (and link-local 169.254.169.253); the .2 address is reserved in every subnet. Traditional subnetting often subtracts two, but AWS subtracts five. A /16 VPC can contain 256 nonoverlapping /24 blocks mathematically; service quotas and reserved addresses still apply.

### Balerica addressing standard

VPC: 10.20.0.0/16 (inside 10.0.0.0/8).

| Tier | AZ A | AZ B | AZ C |
|---|---|---|---|
| Public | 10.20.1.0/24 | 10.20.2.0/24 | 10.20.3.0/24 |
| Private 1 | 10.20.11.0/24 | 10.20.12.0/24 | 10.20.13.0/24 |
| Private 2 | 10.20.21.0/24 | 10.20.22.0/24 | 10.20.23.0/24 |

Nine subnets provide 2,259 normally assignable addresses before resources consume them. The third octet identifies tier and AZ. 10.20.13.47 is application tier C; 10.20.22.81 is database tier B. /24 is our teaching baseline, not a universal engineering rule: larger or smaller subnets should follow capacity planning. /20 boundaries in the third octet are multiples of 16; 10.20.0.0/20 covers third octets 0–15 and overlaps several of our /24s.

### Private IP does not mean private subnet

Both public and private AWS subnets can use RFC 1918 addresses. A public subnet has a direct route to an Internet Gateway. An EC2 instance additionally needs a public IPv4 address and permitted traffic to reach the Internet over IPv4. A private subnet lacks that direct route. It can still reach other VPC subnets via the local route, subject to security rules. NAT can provide outbound connectivity later without direct unsolicited inbound Internet access.

For a packet to 10.20.22.81, the local 10.20.0.0/16 route is more specific than 0.0.0.0/0 and wins by longest-prefix matching. Aurora can therefore remain private while EC2 connects to it. A route is not permission: the database security group must allow the application traffic.

### Avoid overlapping networks

Two isolated VPCs may reuse the same CIDR, but connecting them via peering, VPN or Transit Gateway requires careful nonoverlapping address planning. 10.20.0.0/16 can still overlap a corporate network. Check existing allocations before connecting networks. Do not change or delete the default VPC for this exercise.

### Practice before opening the AWS Console

1. Convert 21 and 23 to binary.
2. Identify the tier and AZ for 10.20.12.50.
3. Calculate the mask, total addresses and AWS assignable addresses for /26.
4. Does 10.20.13.0/24 overlap 10.20.0.0/20?
5. Is 172.31.255.254 RFC 1918? What about 172.32.0.1?
6. Why can an EC2 instance in a public subnet connect to a private Aurora instance without a NAT gateway?
7. Divide 10.20.50.0/24 into four /26 networks.

### Answer key (attempt first)

1. 00010101 and 00010111. 2. Private 1, AZ B. 3. 255.255.255.192; 64 total, 59 AWS assignable. 4. Yes. 5. Yes; no. 6. Local VPC routing plus permitted security controls. 7. 10.20.50.0/26, 10.20.50.64/26, 10.20.50.128/26, 10.20.50.192/26.

### Reading

- [RFC 1918](https://www.rfc-editor.org/rfc/rfc1918.html): sections 2–5, motivation, private address space, advantages/disadvantages and operational considerations.
- [RFC 4632 — CIDR](https://www.rfc-editor.org/rfc/rfc4632.html): prefix notation and aggregation.
- [AWS subnet sizing](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html): AWS-specific reserved addresses.
- [AWS route tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html): subnet associations and routing.

Deliverable: explain the three private ranges, show binary calculations, and reproduce the nine-subnet plan without copying the script. Chewbacca expects you to understand the network before automating it.
# Subnet Mask — Explained

**Source:** PowerCert Animated Videos — *Subnet Mask - Explained* (September 30, 2021)

## 1. IPv4 Addresses (00:10)

- An IP address identifies a device on a network.
- An IPv4 address contains 32 bits, divided into four 8-bit octets.
- Each octet ranges from 0 to 255.
- The network ID identifies the network; the host ID identifies a device within that network.

## 2. Subnet Masks (01:11)

A subnet mask determines which bits of an IP address belong to the network and which belong to the host.

- Binary `1` = network bit.
- Binary `0` = host bit.

| Subnet mask | Network bits | Host bits |
|---|---:|---:|
| 255.0.0.0 | 8 | 24 |
| 255.255.0.0 | 16 | 16 |
| 255.255.255.0 | 24 | 8 |
| 255.255.224.0 | 19 | 13 |

## 3. Binary Conversion (01:31)

Each octet contains eight bit positions.

| Bit weight | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 192 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 168 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 255 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 224 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |

Add the weights of the positions containing a `1`.

- 192 = 128 + 64
- 168 = 128 + 32 + 8
- 224 = 128 + 64 + 32

### Example

```text
IP address:   192.168.1.0
Subnet mask:  255.255.255.0

IP binary:    11000000.10101000.00000001.00000000
Mask binary:  11111111.11111111.11111111.00000000
              |------ Network --------|-- Host -|
```

## 4. Network and Host Portions (07:26)

Dividing an IP address into network and host portions allows large networks to be broken into smaller, more manageable networks.

## 5. Purpose of Subnetting (07:50)

Subnetting divides a large network into smaller subnetworks.

Benefits discussed in the video:

- Reduces broadcast traffic.
- Improves network manageability.
- Makes troubleshooting easier.
- Separates departmental broadcast traffic.

Routers normally keep local broadcasts within their originating network. Traffic destined for another subnet is forwarded through the default gateway.

## 6. Subnetting Example (11:01)

A business has 12 computers across three departments and wants separate networks for each department.

Subnetting borrows host bits by changing them from `0` to `1` in the subnet mask.

Starting with a `/24` network:

| Bits borrowed | CIDR | Subnet mask | Subnets | Usable hosts per subnet |
|---:|---|---|---:|---:|
| 0 | /24 | 255.255.255.0 | 1 | 254 |
| 1 | /25 | 255.255.255.128 | 2 | 126 |
| 2 | /26 | 255.255.255.192 | 4 | 62 |
| 3 | /27 | 255.255.255.224 | 8 | 30 |
| 4 | /28 | 255.255.255.240 | 16 | 14 |
| 5 | /29 | 255.255.255.248 | 32 | 6 |
| 6 | /30 | 255.255.255.252 | 64 | 2 |

### Calculation rules illustrated by the example

- Number of subnets = 2^borrowed bits.
- Total addresses per subnet = 2^remaining host bits.
- Usable hosts in these conventional subnets = total addresses − 2.
- The two reserved addresses are the network address and broadcast address.

Each borrowed bit doubles the number of subnets and halves the total addresses per subnet.

**Business solution:** Borrow two bits to create four subnets, using three for the departments. The new subnet mask is `255.255.255.192` (`/26`), with 62 usable host addresses per subnet.

## 7. Subnet Mask Classes (15:03)

The video introduces traditional classful addressing and the default masks for Classes A, B and C.

| Class | Default mask | CIDR | Approximate usable hosts |
|---|---|---|---:|
| A | 255.0.0.0 | /8 | 16 million |
| B | 255.255.0.0 | /16 | 65,000 |
| C | 255.255.255.0 | /24 | 254 |

## 8. CIDR Notation (16:37)

CIDR stands for **Classless Inter-Domain Routing**. Slash notation represents the number of leading `1` bits in a subnet mask.

| CIDR | Subnet mask | Network bits | Host bits |
|---|---|---:|---:|
| /8 | 255.0.0.0 | 8 | 24 |
| /16 | 255.255.0.0 | 16 | 16 |
| /24 | 255.255.255.0 | 24 | 8 |
| /25 | 255.255.255.128 | 25 | 7 |
| /26 | 255.255.255.192 | 26 | 6 |

## Key Takeaways

- IPv4 addresses contain 32 bits and four octets.
- Memorize the eight bit weights: `128, 64, 32, 16, 8, 4, 2, 1`.
- Subnet masks distinguish network bits from host bits.
- Borrowing host bits creates more subnets but reduces their capacity.
- Routers forward traffic between networks.
- CIDR notation specifies the number of network prefix bits.

---

*Study notes based on the supplied video transcript. Tables and calculation rules organize or derive values from the lesson. The video is an introduction to subnet masks, not a complete subnetting course.*



## 4. Network Architecture — Cassiem Davids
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

---

## 5. Subnetting Practice — Cassiem M. Davids


### Q1: Convert 21 and 23 to binary.

**Answer:**

```text
21 = 00010101
23 = 00010111
```

**Work:**

```text
Bit weights: 128 64 32 16 8 4 2 1
21 bits:       0  0  0  1 0 1 0 1
23 bits:       0  0  0  1 0 1 1 1

21 = 16 + 4 + 1 = 21
23 = 16 + 4 + 2 + 1 = 23
```

### Q2: Identify the tier and AZ for 10.20.12.50.

**Answer:**

```text
10.20.12.50 is a private IP address.
The tier and AZ require Theo's subnet allocation table.
```

**Work:**

```text
IP address = 10.20.12.50

Assuming a /24 subnet:
Subnet mask = 255.255.255.0
Network address = 10.20.12.0
Last address = 10.20.12.255

10.20.12.50 falls within this range.
The tier and AZ depend on the subnet configuration.
```

### Q3: Calculate the mask, total addresses and AWS assignable addresses for /26.

**Answer:**

```text
Subnet mask = 255.255.255.192
Total addresses = 64
AWS assignable addresses = 59
```

**Work:**

```text
Binary mask:
11111111.11111111.11111111.11000000

Bit weights: 128 64 32 16 8 4 2 1
Bits:          1  1  0  0 0 0 0 0

128 + 64 = 192

Host bits = 32 - 26 = 6
Total addresses = 2^6 = 64
AWS assignable addresses = 64 - 5 = 59
```

### Q4: Does 10.20.13.0/24 overlap 10.20.0.0/20?

**Answer:**

```text
Yes, 10.20.13.0/24 overlaps 10.20.0.0/20.
```

**Work:**

```text
/20 subnet mask = 255.255.240.0
Block size = 256 - 240 = 16

10.20.0.0/20:
First address = 10.20.0.0
Last address = 10.20.15.255

10.20.13.0/24:
First address = 10.20.13.0
Last address = 10.20.13.255

10.20.13.0/24 falls entirely within
10.20.0.0/20. Therefore, they overlap.
```

### Q5: Is 172.31.255.254 RFC 1918? What about 172.32.0.1?

**Answer:**

```text
172.31.255.254 = Yes, RFC 1918.
172.32.0.1 = No, not RFC 1918.
```

**Work:**

```text
Private range = 172.16.0.0/12
Subnet mask = 255.240.0.0
Block size = 256 - 240 = 16

Last second octet = 16 + 16 - 1 = 31

First address = 172.16.0.0
Last address = 172.31.255.255

172.31.255.254 is within the private range.
172.32.0.1 is outside the private range.
```

### Q6: Why can an EC2 instance in a public subnet connect to a private Aurora instance without a NAT gateway?

**Answer:**

```text
An EC2 instance in a public subnet can connect
to a private Aurora instance using the VPC's
local route without a NAT gateway.
```

**Work:**

```text
EC2 public subnet
        |
    Local route
        |
Aurora private subnet

Both resources are within the same VPC.
They communicate using private IP addresses.

The traffic does not need to travel over the
internet. Security groups and network ACLs
must allow the database traffic.

Therefore, a NAT gateway is not required.
```

### Q7: Divide 10.20.50.0/24 into four /26 networks.

**Answer:**

```text
10.20.50.0/26
10.20.50.64/26
10.20.50.128/26
10.20.50.192/26
```

**Work:**

```text
Original prefix = /24
Required subnets = 4
2^2 = 4

Borrowed bits = 2
New prefix = 24 + 2 = /26
Host bits = 32 - 26 = 6

Addresses per subnet = 2^6 = 64

Subnet 1: 10.20.50.0/26
Range: 10.20.50.0 - 10.20.50.63

Subnet 2: 10.20.50.64/26
Range: 10.20.50.64 - 10.20.50.127

Subnet 3: 10.20.50.128/26
Range: 10.20.50.128 - 10.20.50.191

Subnet 4: 10.20.50.192/26
Range: 10.20.50.192 - 10.20.50.255

Starting addresses:
0
0 + 64 = 64
64 + 64 = 128
128 + 64 = 192

AWS usable per subnet = 64 - 5 = 59

Verification:
4 x 64 = 256 total addresses.
```

### Q8: Convert 192 to binary.

**Answer:**

```text
192 = 11000000
```

**Work:**

```text
Bit weights: 128 64 32 16 8 4 2 1
Bits:          1  1  0  0 0 0 0 0

192 - 128 = 64
64 - 64 = 0

128 + 64 = 192

Binary = 11000000
```

### Q9: Convert 00101101 to decimal.

**Answer:**

```text
00101101 = 45
```

**Work:**

```text
Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  1  0 1 1 0 1

128 x 0 = 0
64 x 0 = 0
32 x 1 = 32
16 x 0 = 0
8 x 1 = 8
4 x 1 = 4
2 x 0 = 0
1 x 1 = 1

32 + 8 + 4 + 1 = 45
```

### Q10: How many total addresses are in a /28? How many can you actually use in an AWS subnet that size?

**Answer:**

```text
Total addresses = 16
AWS usable addresses = 11
```

**Work:**

```text
IPv4 address = 32 bits
Prefix = /28

Host bits = 32 - 28 = 4
Total addresses = 2^4 = 16

AWS reserves 5 addresses.

AWS usable addresses = 16 - 5 = 11
```

### Q11: The Class A private range is 10.0.0.0/8. What are its first and last addresses? Is 10.255.255.254 a private address? Is 11.0.0.1? Why or why not?

**Answer:**

```text
First address = 10.0.0.0
Last address = 10.255.255.255

10.255.255.254 = Private address.
11.0.0.1 = Not an RFC 1918 private address.
```

**Work:**

```text
Network = 10.0.0.0/8
Subnet mask = 255.0.0.0

Binary subnet mask:
11111111.00000000.00000000.00000000

Host bits = 32 - 8 = 24
Total addresses = 2^24 = 16777216

The first 8 bits identify the network.
The remaining 24 bits identify addresses.

First address = 10.0.0.0
Last address = 10.255.255.255

10.255.255.254 belongs to the private range
because its first octet is 10.

11.0.0.1 does not belong to the private range
because its first octet is 11.
```

### Q12: Write the /20 subnet mask in dotted decimal. Show the mask in binary first.

**Answer:**

```text
255.255.240.0
```

**Work:**

```text
Prefix = /20
Network bits = 8 + 8 + 4 = 20

Binary subnet mask:
11111111.11111111.11110000.00000000

Bit weights: 128 64 32 16 8 4 2 1

First octet:
Bits: 1 1 1 1 1 1 1 1
128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255

Second octet:
Bits: 1 1 1 1 1 1 1 1
128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255

Third octet:
Bits: 1 1 1 1 0 0 0 0
128 + 64 + 32 + 16 = 240

Fourth octet:
Bits: 0 0 0 0 0 0 0 0
Total = 0

Subnet mask = 255.255.240.0
```

### Q13: An instance has the address 10.20.37.200/22. What is the network address of its subnet, the last address, and the AWS usable range? How many AWS usable addresses is that?

**Answer:**

```text
Network address = 10.20.36.0
Last address = 10.20.39.255
AWS usable range = 10.20.36.4 - 10.20.39.254
AWS usable addresses = 1019
```

**Work:**

```text
IP address = 10.20.37.200/22
Subnet mask = 255.255.252.0

Block size = 256 - 252 = 4

Third octet boundaries:
0, 4, 8, 12, 16, 20, 24, 28, 32, 36, 40

37 falls between 36 and 40.

Network address = 10.20.36.0

Last third octet = 36 + 4 - 1 = 39
Last address = 10.20.39.255

Host bits = 32 - 22 = 10
Total addresses = 2^10 = 1024
AWS usable addresses = 1024 - 5 = 1019

AWS reserved addresses:
10.20.36.0
10.20.36.1
10.20.36.2
10.20.36.3
10.20.39.255

First usable address = 10.20.36.4
Last usable address = 10.20.39.254
```

### Q14: Your VPC is 10.84.0.0/16. Which of these could be a subnet in it: a) 10.84.4.0/22, b) 10.84.6.0/23, c) 10.84.5.0/23, d) 10.85.0.0/24? For each one that can't, say why. Then: do any of the valid ones overlap each other?

**Answer:**

```text
A) 10.84.4.0/22 = Valid.
B) 10.84.6.0/23 = Valid.
C) 10.84.5.0/23 = Invalid boundary as written.
D) 10.85.0.0/24 = Outside the VPC.

A and B overlap.
```

**Work:**

```text
VPC = 10.84.0.0/16
First address = 10.84.0.0
Last address = 10.84.255.255

A) 10.84.4.0/22

Subnet mask = 255.255.252.0
Block size = 256 - 252 = 4
4 / 4 = 1 with no remainder.

First address = 10.84.4.0
Last address = 10.84.7.255

The subnet is inside the VPC and starts
on a valid boundary.

B) 10.84.6.0/23

Subnet mask = 255.255.254.0
Block size = 256 - 254 = 2
6 / 2 = 3 with no remainder.

First address = 10.84.6.0
Last address = 10.84.7.255

The subnet is inside the VPC and starts
on a valid boundary.

C) 10.84.5.0/23

Block size = 2
5 / 2 = 2 with a remainder of 1.

The third octet must be a multiple of 2.
5 is not a multiple of 2.

The correct network boundary would be
10.84.4.0/23.

D) 10.85.0.0/24

The VPC begins with 10.84.
The proposed subnet begins with 10.85.

Therefore, it is outside the VPC.

Overlap check:

A: 10.84.4.0 - 10.84.7.255
B: 10.84.6.0 - 10.84.7.255

Subnet B falls within subnet A.
They cannot both exist as separate subnets
in the same VPC.
```

### Q15: A team needs a subnet with at least 500 usable addresses in AWS. What is the smallest subnet (largest prefix number) that works? Show why one size smaller doesn't.

**Answer:**

```text
/23 is the smallest subnet that provides
at least 500 AWS usable addresses.
```

**Work:**

```text
Required usable addresses = 500
AWS reserved addresses = 5

Required total = 500 + 5 = 505

2^8 = 256
2^9 = 512

512 is the smallest power of 2 that
provides at least 505 addresses.

Host bits = 9
Prefix = 32 - 9 = /23

Total addresses = 512
AWS usable addresses = 512 - 5 = 507

One size smaller:

Prefix = /24
Host bits = 32 - 24 = 8
Total addresses = 2^8 = 256
AWS usable addresses = 256 - 5 = 251

251 is less than 500.
507 is greater than 500.

Therefore, /23 is the smallest subnet
that meets the requirement.
```

### Q16: Split 10.84.10.0/24 into 8 equal subnets. What prefix do they use? List all eight.

**Answer:**

```text
10.84.10.0/27
10.84.10.32/27
10.84.10.64/27
10.84.10.96/27
10.84.10.128/27
10.84.10.160/27
10.84.10.192/27
10.84.10.224/27
```

**Work:**

```text
Original prefix = /24
Required subnets = 8

2^3 = 8

Borrowed bits = 3
New prefix = 24 + 3 = /27

Host bits = 32 - 27 = 5
Addresses per subnet = 2^5 = 32

256 / 8 = 32

Starting addresses:
0
0 + 32 = 32
32 + 32 = 64
64 + 32 = 96
96 + 32 = 128
128 + 32 = 160
160 + 32 = 192
192 + 32 = 224

Subnet 1:
10.84.10.0 - 10.84.10.31

Subnet 2:
10.84.10.32 - 10.84.10.63

Subnet 3:
10.84.10.64 - 10.84.10.95

Subnet 4:
10.84.10.96 - 10.84.10.127

Subnet 5:
10.84.10.128 - 10.84.10.159

Subnet 6:
10.84.10.160 - 10.84.10.191

Subnet 7:
10.84.10.192 - 10.84.10.223

Subnet 8:
10.84.10.224 - 10.84.10.255

AWS usable per subnet = 32 - 5 = 27

Verification:
8 x 32 = 256 total addresses.
```

### Q17: A subnet mask is 255.255.255.224. What is the prefix (/?)? How many total addresses, and how many AWS usable?

**Answer:**

```text
Prefix = /27
Total addresses = 32
AWS usable addresses = 27
```

**Work:**

```text
Subnet mask = 255.255.255.224

Bit weights: 128 64 32 16 8 4 2 1
Bits:          1  1  1  0 0 0 0 0

128 + 64 + 32 = 224

Binary subnet mask:
11111111.11111111.11111111.11100000

Network bits = 8 + 8 + 8 + 3 = 27
Prefix = /27

Host bits = 32 - 27 = 5
Total addresses = 2^5 = 32
AWS usable addresses = 32 - 5 = 27
```

### Q18: Design under constraints. Your VPC is 10.50.0.0/16. You need 3 public subnets with at least 200 usable addresses each, and 6 private subnets with at least 1,000 usable addresses each, spread across 3 AZs. Give a CIDR for all nine. None may overlap, and each must start on a valid boundary for its size. Explain how you chose the sizes and the starting addresses.

**Answer:**

```text
VPC = 10.50.0.0/16

Public subnets:

Public-A: 10.50.1.0/24
AZ: us-east-1a

Public-B: 10.50.2.0/24
AZ: us-east-1b

Public-C: 10.50.3.0/24
AZ: us-east-1c

Private application subnets:

Private-App-A: 10.50.4.0/22
AZ: us-east-1a

Private-App-B: 10.50.8.0/22
AZ: us-east-1b

Private-App-C: 10.50.12.0/22
AZ: us-east-1c

Private database subnets:

Private-DB-A: 10.50.16.0/22
AZ: us-east-1a

Private-DB-B: 10.50.20.0/22
AZ: us-east-1b

Private-DB-C: 10.50.24.0/22
AZ: us-east-1c
```

**Work:**

```text
Step 1: Calculate public subnet size.

Required usable addresses = 200
AWS reserved addresses = 5

200 + 5 = 205

2^7 = 128 (too small)
2^8 = 256 (large enough)

Prefix = 32 - 8 = /24

AWS usable addresses = 256 - 5 = 251

Each public subnet provides 251 usable
addresses, meeting the requirement of 200.

Step 2: Calculate private subnet size.

Required usable addresses = 1000
AWS reserved addresses = 5

1000 + 5 = 1005

2^9 = 512 (too small)
2^10 = 1024 (large enough)

Prefix = 32 - 10 = /22

AWS usable addresses = 1024 - 5 = 1019

Each private subnet provides 1019 usable
addresses, meeting the requirement of 1000.

Step 3: Calculate subnet boundaries.

Public subnet mask = 255.255.255.0
Public block size = 256 - 0 = 256

Public third octets:
1, 2, 3

Private subnet mask = 255.255.252.0
Private block size = 256 - 252 = 4

Private third octets:
4
4 + 4 = 8
8 + 4 = 12
12 + 4 = 16
16 + 4 = 20
20 + 4 = 24

All private subnets begin on valid
multiples of 4.

Step 4: Verify subnet ranges.

Public-A:
10.50.1.0 - 10.50.1.255

Public-B:
10.50.2.0 - 10.50.2.255

Public-C:
10.50.3.0 - 10.50.3.255

Private-App-A:
10.50.4.0 - 10.50.7.255

Private-App-B:
10.50.8.0 - 10.50.11.255

Private-App-C:
10.50.12.0 - 10.50.15.255

Private-DB-A:
10.50.16.0 - 10.50.19.255

Private-DB-B:
10.50.20.0 - 10.50.23.255

Private-DB-C:
10.50.24.0 - 10.50.27.255

None of the subnet ranges overlap.

Step 5: Verify VPC capacity.

VPC host bits = 32 - 16 = 16
VPC total addresses = 2^16 = 65536

Public allocation:
3 x 256 = 768

Private allocation:
6 x 1024 = 6144

Total allocated addresses:
768 + 6144 = 6912

Remaining unallocated addresses:
65536 - 6912 = 58624

Total AWS usable public addresses:
3 x 251 = 753

Total AWS usable private addresses:
6 x 1019 = 6114

Total AWS usable addresses:
753 + 6114 = 6867

All nine subnets are within the VPC,
meet the address requirements, start on
valid boundaries, and do not overlap.

Each AZ contains one public subnet and
two private subnets.
```

### Q19: Which way does the packet go? A subnet's route table has three routes:

**Answer:**

```text
Destination      Target
10.20.0.0/16     local
10.30.0.0/16     pcx-0abc (a VPC peering connection)
0.0.0.0/0        igw-0abc (the Internet Gateway)

For each destination, which route is used: a) 10.20.22.81, b) 10.30.4.4, c) 8.8.8.8, d) 10.99.0.5? Then answer: 0.0.0.0/0 matches every address, so why doesn't 10.20.22.81 go to the Internet Gateway? And what really happens to the packet in d)?

Answer:
A) 10.20.22.81 = Local route.
B) 10.30.4.4 = VPC peering connection.
C) 8.8.8.8 = Internet Gateway.
D) 10.99.0.5 = Internet Gateway, but the
   packet cannot reach its destination
   through the public internet.
```

**Work:**

```text
Route table:

Destination       Target
10.20.0.0/16      local
10.30.0.0/16      pcx-0abc
0.0.0.0/0         igw-0abc

A) 10.20.22.81

Matches 10.20.0.0/16.
Matches 0.0.0.0/0.

16 is greater than 0.

The /16 route is more specific.
Selected route = local.

B) 10.30.4.4

Matches 10.30.0.0/16.
Matches 0.0.0.0/0.

16 is greater than 0.

The /16 route is more specific.
Selected route = pcx-0abc.

C) 8.8.8.8

Does not match 10.20.0.0/16.
Does not match 10.30.0.0/16.
Matches 0.0.0.0/0.

Selected route = igw-0abc.

D) 10.99.0.5

Does not match 10.20.0.0/16.
Does not match 10.30.0.0/16.
Matches 0.0.0.0/0.

Selected route = igw-0abc.

However, 10.99.0.5 belongs to the
10.0.0.0/8 RFC 1918 private range.

Private IP addresses are not routable
over the public internet.

The packet cannot reach its destination
and is dropped.

An appropriate private route would be
required to reach the destination.

The reason 10.20.22.81 does not go to
the Internet Gateway is because AWS
uses the longest prefix match.

The /16 route is more specific than /0.
```

### Q20: Don't collide with the office. Your company's on-premises network uses 10.0.0.0/12, and you're about to connect a new VPC to it over a VPN. Which of these VPC CIDRs are safe (no overlap): a) 10.20.0.0/16, b) 10.8.0.0/16, c) 10.15.0.0/16, d) 10.16.0.0/12? Prove every answer in binary, using the second octet.

**Answer:**

```text
A) 10.20.0.0/16 = Safe.
B) 10.8.0.0/16 = Not safe.
C) 10.15.0.0/16 = Not safe.
D) 10.16.0.0/12 = Safe.
```

**Work:**

```text
Office network = 10.0.0.0/12
Subnet mask = 255.240.0.0

Binary subnet mask:
11111111.11110000.00000000.00000000

Block size = 256 - 240 = 16

Office first address = 10.0.0.0
Office last address = 10.15.255.255

Office second octet:

Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  0  0 0 0 0 0

Sum = 0
Binary = 00000000
First four bits = 0000

A) 10.20.0.0/16

Second octet = 20

Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  0  1 0 1 0 0

16 + 4 = 20

Binary = 00010100
First four bits = 0001
Office bits = 0000

0001 does not match 0000.

Therefore, there is no overlap.

SAFE.

B) 10.8.0.0/16

Second octet = 8

Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  0  0 1 0 0 0

8 = 8

Binary = 00001000
First four bits = 0000
Office bits = 0000

0000 matches 0000.

Therefore, the networks overlap.

NOT SAFE.

C) 10.15.0.0/16

Second octet = 15

Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  0  0 1 1 1 1

8 + 4 + 2 + 1 = 15

Binary = 00001111
First four bits = 0000
Office bits = 0000

0000 matches 0000.

Therefore, the networks overlap.

NOT SAFE.

D) 10.16.0.0/12

Second octet = 16

Bit weights: 128 64 32 16 8 4 2 1
Bits:          0  0  0  1 0 0 0 0

16 = 16

Binary = 00010000
First four bits = 0001
Office bits = 0000

0001 does not match 0000.

First address = 10.16.0.0
Last address = 10.31.255.255

Therefore, there is no overlap with the
office network.

SAFE.

Final verification:
Options A and D do not overlap with the
office network. However, A and D overlap
with each other.
```

---

## 6. Required — Cisco Binary Game

**Submission:** `screenshots/binary_game_high_score.jpg`

**Game:** [Cisco Binary Game](https://learningcontent.cisco.com/games/binary/index.html)

| Item | Result |
| --- | --- |
| High score | 5,550 |
| Level | 3 |
| Rank | 1 |
| Computer clock and date visible | No |
| Multiple attempts | Not verified |
| Evidence status | Partial — screenshot with clock and date still required |

### Screenshot

![Cisco Binary Game high score of 5550, level 3](screenshots/binary_game_high_score.jpg)

### Binary practice reference

```text
Bit weights: 128 64 32 16 8 4 2 1
```

Subnet mask octet values: `0, 128, 192, 224, 240, 248, 252, 254, 255`.

The goal is to practice converting decimal numbers from 0 to 255 into binary. Play more than once and capture the game score with the computer clock and date visible in the same screenshot.
 Need to complete.