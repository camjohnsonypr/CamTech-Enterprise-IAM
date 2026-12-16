# CamTech Enterprise IAM Lab

## Project Overview

A hands-on enterprise Identity and Access Management (IAM) home lab designed to simulate real-world IT administration, technical support, and identity security operations.

CamTech is a fictional organization with Sales, Information Technology, and Management departments.

This project demonstrates traditional on-premises Active Directory administration, PowerShell automation, and cloud identity management using Microsoft Entra ID.

## Technologies

- Windows Server 2025
- Windows 11
- Oracle VirtualBox
- Active Directory Domain Services
- Microsoft Entra ID
- Windows PowerShell
- DNS
- Group Policy
- NTFS Permissions
- Role-Based Access Control (RBAC)

## Project Documentation

| Chapter | Description |
|---|---|
| [01 - Enterprise Infrastructure](./01-infrastructure) | Virtual machines and enterprise network configuration |
| [02 - Active Directory](./02-active%20directory) | Domain services, organizational units and domain authentication |
| [03 - Role-Based Access Control](./03-RBAC) | Security groups, file permissions and access validation |
| [04 - Identity Lifecycle Management](./04-Identity-Lifecycle) | Employee onboarding, transfers and offboarding |
| [05 - IT and IAM Troubleshooting](./05-IT-IAM-Troubleshooting) | Account lockouts and DNS troubleshooting |
| [06 - PowerShell Automation](./06-PowerShell-Automation) | Individual and bulk employee provisioning |
| [07 - Microsoft Entra ID](./07-Microsoft-Entra-ID) | Cloud identity administration and lifecycle management |

## Enterprise Environment

### On-Premises Infrastructure

- Domain: camtech.com
- Domain Controller: DC-01
- Domain Controller IP: 192.168.10.10
- Domain-joined Windows 11 employee workstation
- Isolated virtual network

### Cloud Infrastructure

- Microsoft Entra ID Free tenant
- Cloud-only employee identities
- Departmental security groups
- Built-in administrative roles

The on-premises and cloud environments operate independently. Hybrid identity synchronization was outside the scope of this project.

## Skills Demonstrated

### Identity and Access Management

- User account provisioning and deprovisioning
- Joiner, Mover, Leaver (JML) lifecycle management
- Role-based access control
- Security group administration
- Least privilege
- Password resets
- Account lockout resolution
- Cloud session revocation

### Technical Support

- Windows Server administration
- Windows workstation administration
- Domain authentication
- DNS troubleshooting
- Group Policy configuration
- File share permissions
- Simulated support ticket resolution

### PowerShell Automation

- Active Directory PowerShell cmdlets
- CSV-based employee provisioning
- Variables and foreach loops
- Automated security group assignments
- Account activation and verification

## Automation Resources

- [Sample Employee CSV](./06-PowerShell-Automation/employees.csv)
- [Bulk Onboarding PowerShell Script](./06-PowerShell-Automation/Bulk-Onboarding.ps1)

The published onboarding script consolidates individually practiced commands into a reusable example. The consolidated script has not been independently tested as a single execution.

## Security Principles

- Least privilege
- Role-based access control
- Identity lifecycle management
- Account and access validation
- Secure credential handling
- Authentication and authorization
- MFA and administrative role awareness

## Project Status

All seven foundational lab chapters completed.

Ongoing development focuses on independent troubleshooting, PowerShell proficiency, and cloud identity administration.

## Disclaimer

This project is an independent educational home lab. All employee identities, business operations, and support tickets are fictional.

This project represents practical lab experience rather than production enterprise administration.
