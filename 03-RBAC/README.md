# 03 — Role-Based Access Control (RBAC)

## Objective

Implement and validate department-based access controls to ensure employees can only access company resources necessary for their job responsibilities.

## Business Scenario

CamTech requires its Sales department to have access to sensitive sales documents while preventing unauthorized employees from accessing those resources.

## Access Policy

| Employee | Department | Sales Access |
|---|---|---|
| Nathan | Sales | Allowed |
| Michael Anderson | Sales | Allowed |
| Sarah Miller | IT | Restricted |

## Implementation

- Created a Global Security Group named GG_Sales in Active Directory.
- Assigned Nathan and Michael to the security group.
- Created a departmental file share on the domain controller.
- Removed broad Everyone share permissions.
- Configured group-based network share permissions.
- Disabled NTFS permission inheritance.
- Removed unnecessary general user permissions.
- Assigned Modify permissions to GG_Sales.
- Preserved essential administrative and system permissions.

## Evidence 1 — NTFS Permission Configuration

![Sales NTFS Permissions](01-sales-ntfs-permissions.webp)

## Evidence 2 — Authorized Employee Access

Nathan successfully accessed, modified, and saved the Sales report from a domain-joined workstation.

![Nathan Authorized Access](Nathangranted.png)

## Evidence 3 — Unauthorized Access Prevention

Sarah attempted to access the Sales network share but was denied access because she did not possess the required permissions.

![Sarah Access Denied](sarahdenied.png)

## Access Validation Results

| Test | Expected Result | Actual Result | Status |
|---|---|---|---|
| Nathan accesses Sales resources | Allowed | Allowed | PASS |
| Nathan modifies and saves report | Allowed | Allowed | PASS |
| Michael accesses and modifies resources | Allowed | Allowed | PASS |
| Sarah accesses Sales resources | Denied | Denied | PASS |

## Security Principles Demonstrated

- Role-Based Access Control (RBAC)
- Principle of Least Privilege
- Authentication and Authorization
- Implicit Deny
- Access Provisioning
- Access Validation
- Permission Inheritance

## Business Relevance

Restricting employee access based on job responsibilities reduces unnecessary exposure of sensitive information, limits insider threats, and reduces the potential impact of compromised employee accounts.

Using security groups also allows organizations to manage permissions efficiently without configuring access individually for every employee.

## Project Outcome

Successfully implemented and validated department-based access controls within a simulated enterprise Active Directory environment.
