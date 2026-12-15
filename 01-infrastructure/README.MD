# 01 — Enterprise Infrastructure

## Objective

Build an isolated virtual enterprise environment to simulate real-world IT administration, cybersecurity, and identity management operations for a fictional company named CamTech.

## Virtual Machine Configuration

| Configuration | CamTech Server | Employee PC |
|---|---|---|
| Operating System | Windows Server 2025 | Windows 11 Pro |
| RAM | 4 GB | 4 GB |
| CPU | 2 cores | 2 cores |
| Storage | 80 GB | 80 GB |
| Network | Camtech LAN | Camtech LAN |
| Role | Domain Controller | Employee Workstation |

## Implementation

- Deployed two virtual machines using Oracle VirtualBox.
- Configured an isolated internal virtual network.
- Configured a static IP address for the domain controller.
- Installed Active Directory Domain Services (AD DS) and DNS.
- Established the camtech.com domain.
- Successfully joined the Windows 11 workstation to the domain.
- Verified domain connectivity and employee authentication.

## Business Relevance

This infrastructure simulates a centralized enterprise environment where administrators can manage employee identities, authentication, security policies, and access to company resources.

## Skills Demonstrated

- Virtualization
- Windows Server administration
- Windows workstation configuration
- Network configuration
- Active Directory deployment
- DNS configuration
- Domain connectivity troubleshooting

## Infrastructure Evidence

Screenshots documenting the virtual environment will be included in this directory.
