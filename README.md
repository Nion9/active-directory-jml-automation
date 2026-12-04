\# Active Directory Identity Lifecycle Management (JML) \& PowerShell Automation



\## Project Overview



This project simulates an enterprise IT environment for a fictional Australian organisation, AussieTech Solutions. It demonstrates employee identity lifecycle management through Joiner, Mover and Leaver (JML) processes using Active Directory, PowerShell and Windows Server 2025.



The project focuses on user provisioning, role-based access management, employee offboarding, account recovery, audit logging and automated reporting.



\## Project Objectives



\- Provision employee accounts using CSV-based bulk onboarding.

\- Manage departmental organisational units and security groups.

\- Update employee access following departmental transfers.

\- Securely disable departing employee accounts.

\- Restore employee accounts using saved attributes and group memberships.

\- Maintain ticket-based audit logs.

\- Automate employee reporting using PowerShell and Task Scheduler.

\- Validate domain authentication and security group membership from a Windows 11 workstation.



\## Technologies Used



| Technology | Purpose |

|---|---|

| Windows Server 2025 | Enterprise server environment |

| Windows 11 Pro | End-user workstation |

| Active Directory Domain Services | Identity and access management |

| PowerShell | Administration and automation |

| DNS | Domain name resolution |

| Oracle VirtualBox | Virtualisation |

| Task Scheduler | Scheduled report generation |

| CSV | Employee onboarding data |

| XML | Account attribute and membership snapshots |

| HTML | Employee reporting |



\## Lab Architecture



| Component | Configuration |

|---|---|

| Organisation | AussieTech Solutions |

| Domain | corp.example.test |

| Domain Controller | DC01 |

| Client Workstation | CLIENT01 |

| Server IP | 192.168.50.10 |

| Client IP | 192.168.50.20 |

| Subnet | 192.168.50.0/24 |

| Internal Network | ITLAB |



\## Active Directory Structure



\- AussieTech-Solutions

&#x20; - JML-Lab

&#x20;   - IT

&#x20;   - HR

&#x20;   - Finance

&#x20;   - Sales

&#x20;   - Operations

&#x20;   - Management

&#x20;   - Security-Groups

&#x20;   - Disabled-Users



\## Implementation



\### 1. Joiner — Employee Onboarding



\- Created six simulated employee accounts.

\- Used CSV-based PowerShell commands for bulk provisioning.

\- Assigned employees to departmental organisational units.

\- Configured departmental security group memberships.

\- Assigned temporary passwords and enforced password changes at first logon.

\- Recorded onboarding activities in audit logs.



\### 2. Mover — Employee Transfer



Transferred employee JML002, Emma Brown, from HR to IT.



\- Updated departmental information and job title.

\- Moved the account to the IT organisational unit.

\- Removed previous HR security group membership.

\- Assigned the IT security group.

\- Validated updated group membership from CLIENT01.



\### 3. Leaver — Employee Offboarding



Performed a simulated offboarding operation for employee JML003, Noah Taylor.



\- Exported account attributes and group memberships.

\- Disabled the employee account.

\- Removed departmental security group membership.

\- Moved the account to the Disabled-Users organisational unit.

\- Recorded the operation in the audit log.



\### 4. Account Recovery



Simulated recovery of an offboarded employee.



\- Retrieved previously exported account information.

\- Restored departmental organisational unit placement.

\- Restored security group membership.

\- Reset the employee password.

\- Re-enabled the account.

\- Verified the restored account configuration.



\### 5. Audit Logging



Implemented reusable PowerShell logging functionality to record employee lifecycle operations, including:



\- Timestamps

\- Action types

\- Ticket references

\- Operation descriptions

\- Correction entries



Original audit entries were retained when corrections were required.



\### 6. Automated Employee Reporting



Developed a reusable PowerShell reporting script that retrieves employee information from Active Directory and generates a formatted HTML report.



The report includes employee information, department, account status and summary statistics.



Configured Windows Task Scheduler to execute the reporting script daily at 9:00 AM.



Successful execution was verified by manually triggering the scheduled task and checking the task result and report modification timestamp.



\## Final Employee Status



| Employee ID | Employee | Department | Status |

|---|---|---|---|

| JML001 | Oliver Smith | IT | Active |

| JML002 | Emma Brown | IT | Active |

| JML003 | Noah Taylor | Finance | Active |

| JML004 | Amelia White | Sales | Active |

| JML005 | Lucas Harris | Operations | Active |

| JML006 | Mia Clark | Management | Active |



\## Testing and Validation



| Test | Result |

|---|---|

| Employee account provisioning | Passed |

| Departmental group assignment | Passed |

| Employee transfer | Passed |

| Previous group removal | Passed |

| Employee account disabling | Passed |

| Account attribute and membership recovery | Passed |

| Audit log generation | Passed |

| HTML report generation | Passed |

| Scheduled task execution on demand | Passed |

| Client domain authentication | Passed |

| Client security group validation | Passed |



\## Troubleshooting Experience



During implementation, several technical issues were investigated and resolved:



\- Incorrect Active Directory account attributes.

\- PowerShell syntax and property errors.

\- Incorrect Task Scheduler execution arguments.

\- Domain authentication failure caused by an offline domain controller.

\- Employee password reset and login recovery.

\- Audit log corrections and ticket reference validation.



\## Security Considerations



\- Role-based access management through security groups.

\- Temporary passwords with mandatory password changes.

\- Account disabling during employee offboarding.

\- Removal of obsolete departmental group memberships.

\- Ticket-based audit logging.

\- Exclusion of credentials and sensitive account snapshots from the public repository.



\## Project Limitations



This project was implemented in a simulated enterprise environment.



Employee lifecycle operations were performed using PowerShell commands, supported by reusable configuration, logging and reporting scripts. A fully integrated end-to-end JML automation application was not implemented.



XML snapshots preserve selected account attributes and group memberships rather than providing a complete Active Directory backup.



Scheduled task execution was verified on demand. Unattended daily execution and actual file-share access using the JML security groups were not independently tested.



\## Skills Demonstrated



\- Active Directory administration

\- Identity and access management

\- Joiner, Mover and Leaver processes

\- Role-based access control

\- PowerShell scripting

\- Windows Server administration

\- Windows 11 troubleshooting

\- Account provisioning and recovery

\- Incident and service request management

\- Audit logging

\- Automated reporting

\- Technical documentation



\## Conclusion



This project demonstrates practical identity administration and IT support capabilities within a simulated enterprise environment. It reflects common responsibilities associated with IT Support, Service Desk, Desktop Support and Junior Systems Administrator roles.



\## Disclaimer



AussieTech Solutions is a fictional organisation. All employee identities and operational scenarios are simulated for educational and professional portfolio purposes.

