# Chapter 6 — PowerShell Automation

## Objective

Automate enterprise identity and access management tasks using Windows PowerShell and Active Directory.

## Technologies Used

- Windows Server 2025
- Windows 11
- Active Directory Domain Services
- Windows PowerShell
- CSV-based automation
- Role-Based Access Control (RBAC)

---

## 1. Active Directory Administration

Used PowerShell to retrieve employee account information, verify account status, and inspect security group memberships.

Commands practiced:

- Get-ADUser
- Get-ADPrincipalGroupMembership
- Select-Object
- Where-Object

## 2. Individual Employee Onboarding

Created a fictional employee, Jessica Smith, within the Sales department.

Performed the following tasks using PowerShell:

- Created the Active Directory account.
- Configured a temporary password.
- Enabled the employee account.
- Assigned GG_Sales security group membership.
- Verified account status and permissions.

![Jessica Provisioned](jessicaProvisioned.png)

### Access Validation

Successfully authenticated on the domain-joined employee workstation and verified access to the Sales departmental file share.

![Jessica Access Granted](jessicaaccessgranted.png)

## 3. Employee Offboarding

Simulated employee termination using PowerShell.

- Disabled the employee account.
- Removed departmental security group membership.
- Verified the disabled account status.
- Preserved the identity record.

![Jessica Offboarded](jessicaoffboarded.png)

---

## 4. Bulk Employee Onboarding

Created a CSV file containing five fictional employees across three departments.

| Employee | Username | Department | Security Group |
|---|---|---|---|
| James Wilson | jwilson | Sales | GG_Sales |
| Emily Davis | edavis | IT | GG_IT |
| Robert Brown | rbrown | Sales | GG_Sales |
| Ashley Taylor | ataylor | Management | GG_Management |
| Daniel Clark | dclark | IT | GG_IT |

### Automation Workflow

1. Imported employee information using Import-Csv.
2. Stored employee records in a PowerShell variable.
3. Used foreach loops to process individual records.
4. Dynamically determined departmental organizational units.
5. Created five Active Directory accounts.
6. Created the Management security group.
7. Automated departmental security group assignments.
8. Configured temporary passwords.
9. Required password changes at first login.
10. Enabled and verified employee accounts.

![Bulk Onboarding](bulkonboarding.png)

## 5. Troubleshooting

During bulk account activation, a password operation returned a password policy error.

Investigation included:

- Reviewing the default domain password policy.
- Checking minimum password length.
- Reviewing password complexity settings.
- Checking for fine-grained password policies.
- Isolating the issue by testing an individual employee.
- Retrying the bulk activation process.

All five employee accounts were successfully activated.

The exact cause of the original password rejection was not conclusively determined. No password policy changes were required to complete the activation.

## 6. Security Considerations

- Passwords were entered interactively rather than hardcoded into scripts.
- Accounts were initially created in a disabled state.
- Departmental access was assigned through security groups.
- Account status and group memberships were verified.
- Shared temporary credentials were used strictly for isolated lab convenience.
- Production environments should use unique, strong temporary credentials and secure distribution procedures.

## Skills Demonstrated

- PowerShell administration
- Active Directory automation
- CSV data processing
- Variables and foreach loops
- Identity lifecycle management
- Bulk account provisioning
- Security group administration
- Password policy troubleshooting
- Account status validation

## Business Relevance

Automating identity administration reduces repetitive manual work, improves consistency, and supports scalable employee onboarding and offboarding.

This lab demonstrates foundational automation skills relevant to IT support, systems administration, and Identity and Access Management roles.

All employees, accounts, and business operations are fictional and were created within an isolated educational home lab.
