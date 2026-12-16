# Chapter 7 — Microsoft Entra ID

## Objective

Extend enterprise identity management experience into a cloud-based environment using Microsoft Entra ID.

## Technologies Used

- Microsoft Azure
- Microsoft Entra ID Free
- Cloud identity management
- Security groups
- Directory roles
- Identity lifecycle management

## 1. Cloud Environment Setup

Established a Microsoft Azure free account and accessed the Microsoft Entra ID tenant.

All activities were performed using free-tier identity management features without activating premium trials.

## 2. Cloud Employee Provisioning

Created a fictional cloud-only employee named Nathan.

Configured:

- User Principal Name (UPN)
- Display name
- Department
- Job title
- Employee ID
- Account credentials

The employee identity was created directly in Microsoft Entra ID rather than synchronized from on-premises Active Directory.

## 3. Security Group Administration

Created three departmental security groups:

| Security Group | Department |
|---|---|
| GG_Sales | Sales |
| GG_IT | Information Technology |
| GG_Management | Management |

Used assigned group membership to organize departmental identities.

## 4. Employee Transfer

Practiced cloud identity lifecycle management through a simulated departmental transfer from Sales to IT.

![Cloud Employee Transfer](NathanCloudTransfer.png)

## 5. Administrative Roles

Explored built-in Microsoft Entra ID administrative roles:

- Global Administrator
- User Administrator
- Helpdesk Administrator
- Security Reader

Reviewed the principle of least privilege and the importance of limiting administrative permissions.

No elevated roles were assigned to employee accounts.

## 6. Cloud Password Reset

Simulated an employee password reset support ticket using Microsoft Entra ID administrative controls.

## 7. Authentication Methods

Explored available authentication methods and reviewed the purpose of multi-factor authentication (MFA).

Reviewed authentication recovery concepts and administrative controls.

MFA enforcement and authentication method registration were not configured or tested during this lab.

## 8. Cloud Employee Offboarding

Simulated employee termination using Microsoft Entra ID.

Completed the following tasks:

- Disabled the employee account.
- Removed departmental group membership.
- Revoked authentication sessions.
- Preserved the employee identity record.

![Cloud Employee Offboarding](NathanCloudOffboarded.png)

## Skills Demonstrated

- Microsoft Entra ID administration
- Cloud user provisioning
- Security group management
- Cloud identity lifecycle management
- Password reset administration
- Session revocation
- Directory role fundamentals
- Least privilege principles
- Authentication method awareness

## Business Relevance

Modern organizations frequently use both traditional Active Directory and cloud-based identity platforms.

This chapter demonstrates foundational cloud identity administration skills relevant to IT support, systems administration, and Identity and Access Management positions.

The cloud and on-premises environments were administered independently. Hybrid identity synchronization was outside the scope of this project.

All employee identities and business operations are fictional and were created for educational purposes.
