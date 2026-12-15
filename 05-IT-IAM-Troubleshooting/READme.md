# Chapter 5 — IT & IAM Troubleshooting

## Objective

Simulate common enterprise IT support tickets, investigate technical issues, identify root causes, implement solutions, and validate successful resolutions.

## Technologies Used

- Windows Server 2025
- Windows 11
- Active Directory Domain Services (AD DS)
- Group Policy Management
- Domain Name System (DNS)
- Windows Command Prompt

---

## Ticket #004 — Account Lockout and Recovery

**Employee:** Michael — Sales  
**Priority:** Medium  
**Status:** Resolved

### Reported Issue

Employee was unable to authenticate after multiple incorrect password attempts.

### Security Policy Configuration

Configured a domain-wide account lockout policy using Group Policy Management.

| Policy | Configuration |
|---|---|
| Account lockout threshold | 5 attempts |
| Account lockout duration | 15 minutes |
| Reset lockout counter | 15 minutes |

![Account Lockout Policy](01-account-lockout-policy.png)

### Investigation

- Simulated multiple unsuccessful authentication attempts.
- Confirmed the account lockout.
- Located the affected employee in Active Directory.
- Verified the account's locked status.

![Account Lockout Investigation](michaellockout.png)

### Resolution

Unlocked the employee's account through Active Directory without resetting the password or modifying security group memberships.

![Account Recovery](michaelunlocked.png)

### Validation

- Successful employee authentication.
- Confirmed continued access to Sales departmental resources.
- Existing permissions remained intact.

---

## Ticket #005 — DNS Resolution Failure

**Employee:** Nathan — IT  
**Priority:** Medium  
**Status:** Resolved

### Simulated Issue

Intentionally configured an incorrect DNS server address on the employee workstation to simulate a DNS resolution failure.

### Investigation

Used Windows networking commands to isolate the issue.

| Command | Purpose | Result |
|---|---|---|
| ipconfig /all | Inspect network configuration | Incorrect DNS address identified |
| ping 192.168.10.10 | Test network connectivity | Successful |
| nslookup camtech.com | Test DNS resolution | Timed out |

![DNS Investigation](dnsdiagnosis.png)

### Root Cause

The workstation was configured to use an incorrect preferred DNS server.

- Incorrect DNS: 192.168.10.99
- Correct DNS: 192.168.10.10

Network connectivity remained operational despite the DNS resolution failure.

Existing shared folder access also remained available. The exact mechanism allowing continued access was not independently verified.

### Resolution

- Restored the correct preferred DNS server address.
- Cleared the DNS resolver cache using ipconfig /flushdns.
- Retested domain name resolution using nslookup.

![DNS Resolution Restored](dnsfixed.png)

### Validation

Confirmed successful DNS resolution after restoring the correct network configuration.

---

## Skills Demonstrated

- Active Directory account troubleshooting
- Account lockout policy configuration
- Account recovery
- Group Policy Management
- DNS troubleshooting
- Network connectivity testing
- Root cause analysis
- Incident documentation
- Resolution validation

## Business Relevance

These simulated support tickets demonstrate common responsibilities performed by help desk technicians, IT support analysts, system administrators, and identity and access management professionals.

## Key Takeaways

- Account lockouts and disabled accounts require different administrative actions.
- Password resets are not always necessary to restore account access.
- Successful network connectivity does not guarantee successful DNS resolution.
- Troubleshooting should be based on observed evidence rather than assumptions.
- Technical resolutions should be validated and documented.

All support tickets were simulated within the CamTech Enterprise IAM home lab for educational purposes.
