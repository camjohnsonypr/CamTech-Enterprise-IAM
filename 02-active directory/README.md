# 02 — Active Directory Configuration

## Objective

Implement a centralized identity management environment that allows CamTech to manage employee accounts, authentication, organizational structure, and security groups.

## Domain Configuration

| Configuration | Details |
|---|---|
| Domain Name | camtech.com |
| Domain Controller | DC-01 |
| Server IP Address | 192.168.10.10 |
| Operating System | Windows Server 2025 |
| Client Operating System | Windows 11 Pro |

## Organizational Structure

Created Organizational Units (OUs) to represent the departments within CamTech.

| Department | Employee |
|---|---|
| Information Technology | Sarah Miller |
| Sales | Nathan |
| Sales | Michael Anderson |
| Management | Reserved for future employees |

## Implementation

- Configured Active Directory Domain Services (AD DS).
- Established a centralized Windows domain.
- Created departmental Organizational Units.
- Created and organized employee accounts.
- Joined a Windows 11 workstation to the domain.
- Created a departmental security group for Sales employees.

## Validation

Successfully verified employee identity and domain controller connectivity using PowerShell.

| Command | Purpose | Result |
|---|---|---|
| whoami | Verify the currently authenticated user | Successful |
| nltest /dsgetdc:camtech.com /force | Discover and verify connectivity to the domain controller | Successful |

## Business Relevance

Active Directory allows organizations to centrally manage employee identities instead of managing separate accounts on individual computers.

This provides the foundation for employee onboarding, access management, authentication, security policies, and account deprovisioning.

## Skills Demonstrated

- Active Directory administration
- Organizational Unit management
- Domain controller configuration
- Employee account provisioning
- Security group management
- Domain authentication
- Command-line troubleshooting

## Evidence

The following screenshot demonstrates the Active Directory organizational structure and successful domain controller discovery from the employee workstation.
![Active Directory Configuration and Validation](02-active-directory-validation.png)


