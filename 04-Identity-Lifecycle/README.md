# 04 — Identity Lifecycle Management (JML)

## Objective

Implement and validate the Joiner, Mover, Leaver (JML) identity lifecycle within a simulated enterprise Active Directory environment.

## Business Scenario

CamTech requires employee identities and access permissions to be managed throughout their employment to maintain security, enforce least privilege, and prevent unauthorized access.

## 1. Joiner — Employee Onboarding

**Employee:** Michael

**Department:** Sales

### Implementation

- Created an employee account in Active Directory.
- Assigned the employee to the Sales organizational unit.
- Added the employee to the GG_Sales security group.
- Validated domain authentication.
- Verified access to departmental resources.
- Confirmed the employee could modify and save Sales documents.

**Result:** PASS — Employee successfully onboarded.

## 2. Mover — Department Transfer

**Ticket:** #002

**Employee:** Nathan

**Previous Department:** Sales

**New Department:** IT

### Implementation

- Created the GG_IT security group.
- Created a restricted IT departmental network share.
- Configured group-based share and NTFS permissions.
- Removed Nathan from GG_Sales.
- Added Nathan to GG_IT.
- Moved Nathan to the IT organizational unit.
- Validated access following a new login session.

### Evidence — Previous Access Revoked

![Nathan Sales Access Revoked](NathanMoved.png)

### Evidence — New Access Granted

![Nathan IT Access Granted](NathanITgranted.png)

**Result:** PASS — Previous departmental access revoked and new departmental access provisioned.

## 3. Leaver — Employee Offboarding

**Ticket:** #003

**Employee:** Sarah Miller

**Department:** IT

### Implementation

- Created a Disabled Accounts organizational unit.
- Moved the employee account into the Disabled Accounts OU.
- Disabled the Active Directory account.
- Retained the employee identity for administrative recordkeeping.
- Attempted authentication from a domain-joined workstation.
- Verified that the disabled account could no longer sign in.

### Evidence — Disabled Account Authentication Rejected

![Sarah Account Disabled](SarahDisabled.png)

**Result:** PASS — Employee account disabled and new domain authentication prevented.

## Access Validation Results

| Employee | Test | Expected | Result |
|---|---|---|---|
| Michael | Sales resource access | Granted | PASS |
| Nathan | Previous Sales access | Denied | PASS |
| Nathan | New IT access | Granted | PASS |
| Sarah | Domain authentication | Denied | PASS |

## Troubleshooting and Lessons Learned

- Organizational units organize identities but do not automatically grant or revoke resource permissions.
- Security group membership controls access to departmental resources.
- Changes to group membership may require a new login session to refresh the user's security token.
- Moving an account into a Disabled Accounts OU does not automatically disable the account.
- Account status and access permissions must be independently validated after identity changes.

## Security Principles Demonstrated

- Identity Lifecycle Management
- Joiner, Mover, Leaver (JML)
- User Provisioning and Deprovisioning
- Role-Based Access Control (RBAC)
- Principle of Least Privilege
- Privilege Creep Prevention
- Account Administration
- Access Revocation
- Authentication Validation

## Business Relevance

Effective identity lifecycle management ensures employees receive appropriate access when hired, retain only necessary permissions when changing roles, and lose access when leaving the organization.

These processes reduce unauthorized access, excessive permissions, insider threats, and risks associated with inactive employee accounts.

## Project Outcome

Successfully implemented and validated all three stages of the identity lifecycle within a simulated enterprise Active Directory environment.
