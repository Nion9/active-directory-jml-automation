<div align="center">

# Active Directory Identity Lifecycle Management (JML) | PowerShell Automation

**Joiner. Mover. Leaver. Recovery.**

A simulated enterprise identity and access management environment built in Oracle VirtualBox for a fictional Australian company, AussieTech Solutions.

![Windows Server 2025](https://img.shields.io/badge/Windows%20Server-2025-0078D4?logo=windows&logoColor=white)
![Active Directory](https://img.shields.io/badge/Active%20Directory-DS-34e3b0)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?logo=powershell&logoColor=white)
![VirtualBox](https://img.shields.io/badge/VirtualBox-Lab-183A61?logo=virtualbox&logoColor=white)
![Checks](https://img.shields.io/badge/Manual%20Checks-11%2F11%20Passed-brightgreen)
![Status](https://img.shields.io/badge/Project-Completed-success)

[Interactive Project Report](https://nion9.github.io/active-directory-jml-automation/) · [Screenshot Evidence](#evidence) · [Project Limitations](#project-limitations)

</div>

---

## Project Overview

This project simulates employee identity lifecycle management within a Windows enterprise environment using Active Directory Domain Services (AD DS) and PowerShell.

The objective was to implement, manage and validate common identity management processes encountered in IT Support, Service Desk and Systems Administration environments.

The project covers CSV-based employee onboarding, organisational unit management, departmental security groups, employee transfers, offboarding, account recovery, ticket-based audit logging and scheduled HTML reporting.

A domain-joined Windows 11 workstation was used to validate domain authentication and security group membership.

## At a Glance

| 6 | 4 | 11 | 31 |
|:-:|:-:|:-:|:-:|
| Employee accounts provisioned | Lifecycle processes | Manual validation checks passed | Evidence screenshots |

## Project Objectives

- Implement structured employee identity lifecycle management.
- Provision employee accounts using CSV-based PowerShell commands.
- Manage organisational units and departmental security groups.
- Process employee transfers and remove obsolete group memberships.
- Securely disable departing employee accounts.
- Recover disabled accounts using exported account information.
- Maintain traceable, ticket-based audit logs.
- Automate employee reporting using PowerShell and Task Scheduler.
- Validate identity management operations from a domain-joined workstation.

---

## Identity Lifecycle Workflow

```mermaid
flowchart LR
    CSV[Joiners.csv] -->|New-ADUser| J(Joiner)
    J --> A[Active Employee]
    A -->|Department Transfer| M(Mover)
    M -->|Update OU and Groups| A
    A -->|Snapshot and Disable| L(Leaver)
    L --> D[Disabled-Users OU]
    D -->|Restore Attributes and Groups| R(Recovery)
    R -->|Reset Password and Enable| A
    A -.-> REP[[Scheduled HTML Report]]
```

| Lifecycle Stage | Purpose |
|---|---|
| Joiner | Provision new employee accounts and assign departmental access |
| Mover | Update employee attributes, OU placement and security group membership |
| Leaver | Disable accounts, remove departmental access and preserve recovery information |
| Recovery | Restore account attributes, group membership and authentication capability |

---

## Lab Architecture

```mermaid
flowchart TB
    subgraph VBox["Oracle VirtualBox - ITLAB Internal Network"]
        DC["DC01<br/>Windows Server 2025<br/>AD DS and DNS<br/>192.168.50.10"]
        CL["CLIENT01<br/>Windows 11<br/>192.168.50.20"]
    end
    CL <-->|Domain Authentication and Group Validation| DC
```

### Infrastructure Configuration

| Component | Configuration |
|---|---|
| Organisation | AussieTech Solutions (fictional) |
| Active Directory Domain | `corp.example.test` |
| Domain Controller | DC01 |
| Server Operating System | Windows Server 2025 |
| Server Roles | Active Directory Domain Services and DNS |
| Client Workstation | CLIENT01 |
| Client Operating System | Windows 11 |
| Hypervisor | Oracle VirtualBox |
| Internal Network | ITLAB |
| Network Subnet | `192.168.50.0/24` |
| Domain Controller IP | `192.168.50.10` |
| Client Workstation IP | `192.168.50.20` |

### Active Directory Structure

```text
AussieTech-Solutions
└── JML-Lab
    ├── IT
    ├── HR
    ├── Finance
    ├── Sales
    ├── Operations
    ├── Management
    ├── Security-Groups
    └── Disabled-Users
```

The organisational unit structure separates employees by department and provides a dedicated location for disabled accounts.

---

## Technologies Used

| Technology | Purpose |
|---|---|
| Windows Server 2025 | Enterprise server environment |
| Active Directory Domain Services | Centralised identity management |
| DNS | Domain name resolution |
| PowerShell | Account management, logging and reporting |
| CSV | Structured employee onboarding data |
| XML | Account attribute and group membership snapshots |
| Task Scheduler | Scheduled report execution |
| Windows 11 | Client-side authentication and group validation |
| Oracle VirtualBox | Virtualised lab infrastructure |
| HTML | Employee reporting and interactive project documentation |
| GitHub Pages | Portfolio project presentation |

---

## Implementation

<details open>
<summary><b>1. Joiner — Employee Onboarding</b></summary>

### Objective

Provision new employee identities and assign appropriate departmental access.

### Implementation

- Created six simulated employee accounts using CSV-based PowerShell commands.
- Assigned employees to their respective departmental organisational units.
- Added employees to their departmental security groups.
- Configured temporary passwords.
- Enforced password changes at first logon.
- Performed dry-run validation before key provisioning operations.
- Recorded onboarding activities in the audit log.

### Outcome

All six employee accounts were successfully provisioned and assigned to their respective departments.

</details>

<details>
<summary><b>2. Mover — Department Transfer</b></summary>

### Scenario

Employee JML002, Emma Brown, transferred from Human Resources to Information Technology.

### Implementation

- Updated the employee's department and job title.
- Moved the account from the HR OU to the IT OU.
- Removed the previous HR security group membership.
- Assigned the appropriate IT security group.
- Recorded the transfer against a service request.
- Validated the updated group membership from CLIENT01.

### Outcome

The employee was successfully transferred to the IT department, with obsolete departmental group membership removed.

</details>

<details>
<summary><b>3. Leaver — Employee Offboarding</b></summary>

### Scenario

Employee JML003, Noah Taylor, required account offboarding.

### Implementation

- Exported selected account attributes and group memberships to an XML snapshot.
- Disabled the Active Directory account.
- Removed the departmental security group membership.
- Moved the account to the Disabled-Users OU.
- Recorded the offboarding operation in the audit log.

### Outcome

The employee account was successfully disabled, departmental group membership was removed and recovery information was preserved.

</details>

<details>
<summary><b>4. Account Recovery</b></summary>

### Scenario

The previously offboarded employee account required restoration.

### Implementation

- Imported the saved XML snapshot.
- Restored the appropriate organisational unit placement.
- Restored departmental security group membership.
- Reset the employee password.
- Re-enabled the Active Directory account.
- Verified the restored account configuration.
- Recorded the recovery operation against an incident reference.

### Outcome

The employee account was successfully restored to an active state with its appropriate departmental group membership.

</details>

<details>
<summary><b>5. Ticket-Based Audit Logging</b></summary>

### Objective

Maintain a traceable record of employee identity management activities.

A reusable PowerShell logging function was implemented to record:

- Timestamp
- Administrator
- Ticket reference
- Lifecycle action
- Operation description

### Sample Audit Log

```text
12:31:46 | Administrator | REQ001 | MOVER      | JML002 transfered from HR to IT
12:34:46 | Administrator | REQ007 | CORRECTION | JML002 Mover ticket should be REQ007, not REQ001
13:20:48 | Administrator | REQ008 | LEAVER     | JML003 offboarded
19:45:03 | Administrator | INC003 | RESTORE    | JML003 restored to Finance
```

The original log entries were preserved. An additional correction entry was recorded when an incorrect ticket reference was identified, maintaining the original audit history.

The spelling and formatting in the sample reflect the original lab output.

Full sample: [`logs/Sample-Audit.log`](logs/Sample-Audit.log)

</details>

<details>
<summary><b>6. Automated Employee Reporting</b></summary>

### Objective

Generate a centralised report of employee account information and status.

### Implementation

- Developed a reusable PowerShell reporting script.
- Retrieved employee information from Active Directory.
- Generated a formatted HTML report.
- Included employee details, departments, account status and summary counts.
- Configured Windows Task Scheduler for daily execution at 9:00 AM.
- Triggered the scheduled task manually.
- Verified the task result and report modification timestamp.

### Outcome

The employee report was successfully generated through the scheduled task during on-demand validation.

The unattended daily execution was configured but not independently tested.

</details>

---

## Final Employee Status

| Employee ID | Employee Name | Department | Account Status |
|---|---|---|---|
| JML001 | Oliver Smith | IT | Active |
| JML002 | Emma Brown | IT | Active |
| JML003 | Noah Taylor | Finance | Active |
| JML004 | Amelia White | Sales | Active |
| JML005 | Lucas Harris | Operations | Active |
| JML006 | Mia Clark | Management | Active |

All employee identities are fictional and were created exclusively for this lab.

---

## Testing and Validation

A total of 11 manual validation checks were completed across the identity lifecycle, reporting and client authentication processes.

| ID | Validation Check | Result |
|---|---|---|
| VAL-01 | Employee account provisioning | ✅ Passed |
| VAL-02 | Departmental security group assignment | ✅ Passed |
| VAL-03 | Employee department transfer | ✅ Passed |
| VAL-04 | Previous departmental group removal | ✅ Passed |
| VAL-05 | Employee account disabling | ✅ Passed |
| VAL-06 | Account attribute and membership recovery | ✅ Passed |
| VAL-07 | Audit log generation | ✅ Passed |
| VAL-08 | HTML employee report generation | ✅ Passed |
| VAL-09 | Scheduled task execution on demand | ✅ Passed |
| VAL-10 | Client domain authentication | ✅ Passed |
| VAL-11 | Client security group validation | ✅ Passed |

**Final Result: 11/11 manual validation checks passed.**

These results represent manual functional validation within the simulated lab environment, rather than an automated testing suite or production security assessment.

---

## Evidence

The project includes 31 screenshots documenting infrastructure configuration, implementation, troubleshooting and validation.

Click any screenshot to view the full-resolution evidence.

<table>
<tr>
<td align="center">
<a href="Screenshots/04-JML-Organisational-Units.png">
<img src="Screenshots/04-JML-Organisational-Units.png" width="260" alt="Active Directory organisational unit structure">
</a>
<br><sub>Active Directory OU Structure</sub>
</td>
<td align="center">
<a href="Screenshots/12-Bulk-Employee-Provisioning.png">
<img src="Screenshots/12-Bulk-Employee-Provisioning.png" width="260" alt="Bulk employee provisioning">
</a>
<br><sub>Bulk Employee Provisioning</sub>
</td>
<td align="center">
<a href="Screenshots/31-Final-JML-Audit-Logs.png">
<img src="Screenshots/31-Final-JML-Audit-Logs.png" width="260" alt="Final JML audit logs">
</a>
<br><sub>Final Audit Logs</sub>
</td>
</tr>
<tr>
<td align="center">
<a href="Screenshots/24-Leaver-Disabled-OU-Validation.png">
<img src="Screenshots/24-Leaver-Disabled-OU-Validation.png" width="260" alt="Disabled employee organisational unit validation">
</a>
<br><sub>Employee Offboarding Validation</sub>
</td>
<td align="center">
<a href="Screenshots/29-Scheduled-Task-Success.png">
<img src="Screenshots/29-Scheduled-Task-Success.png" width="260" alt="Successful scheduled task execution">
</a>
<br><sub>Scheduled Task Validation</sub>
</td>
<td align="center">
<a href="Screenshots/33-CLIENT01-Mover-Validation.png">
<img src="Screenshots/33-CLIENT01-Mover-Validation.png" width="260" alt="Client workstation group membership validation">
</a>
<br><sub>Client-Side Group Validation</sub>
</td>
</tr>
</table>

<details>
<summary><b>View All 31 Evidence Screenshots</b></summary>

Screenshot numbers 19 and 20 are unused. The evidence sequence runs from 01 to 18 and 21 to 33.

### Phase 1 — Infrastructure and Configuration

| ID | Evidence |
|---|---|
| 01 | [VirtualBox Lab Environment](Screenshots/01-VirtualBox-Lab-Environment.png) |
| 02 | [DC01 Server Configuration](Screenshots/02-DC01-Server-Configuration.png) |
| 03 | [Project Folder Structure](Screenshots/03-Project-Folder-Structure.png) |
| 04 | [JML Organisational Units](Screenshots/04-JML-Organisational-Units.png) |
| 05 | [Department Security Groups](Screenshots/05-Department-Security-Groups.png) |
| 06 | [PowerShell Safety Guard Validation](Screenshots/06-PowerShell-Safety-Guard-Validation.png) |
| 07 | [PowerShell Logging Script](Screenshots/07-PowerShell-Logging-Script.png) |

### Phase 2 — Joiner

| ID | Evidence |
|---|---|
| 08 | [Employee CSV Data](Screenshots/08-Employee-CSV-Data.png) |
| 09 | [First Employee Provisioning Dry Run](Screenshots/09-First-Employee-Provisioning-Dry-Run.png) |
| 10 | [First Employee AD Validation](Screenshots/10-First-Employee-AD-Validation.png) |
| 11 | [Bulk Onboarding Dry Run](Screenshots/11-Bulk-Onboarding-Dry-Run.png) |
| 12 | [Bulk Employee Provisioning](Screenshots/12-Bulk-Employee-Provisioning.png) |
| 13 | [Employee Group Assignment Dry Run](Screenshots/13-Employee-Group-Assignment-Dry-Run.png) |
| 14 | [Employee Account Activation](Screenshots/14-Employee-Account-Activation.png) |
| 15 | [Joiner Audit Logs](Screenshots/15-Joiner-Audit-Logs.png) |

### Phase 3 — Mover

| ID | Evidence |
|---|---|
| 16 | [Employee Before Transfer](Screenshots/16-Mover-Before-Transfer.png) |
| 17 | [OU Transfer Dry Run](Screenshots/17-Mover-OU-Transfer-Dry-Run.png) |
| 18 | [Security Group Update](Screenshots/18-Mover-Security-Group-Update.png) |

### Phase 4 — Leaver

| ID | Evidence |
|---|---|
| 21 | [Leaver Account Snapshot](Screenshots/21-Leaver-Account-Snapshot.png) |
| 22 | [Leaver Account Disabled](Screenshots/22-Leaver-Account-Disabled.png) |
| 23 | [Leaver Group Removal](Screenshots/23-Leaver-Group-Removal.png) |
| 24 | [Disabled OU Validation](Screenshots/24-Leaver-Disabled-OU-Validation.png) |
| 25 | [Leaver Audit Logs](Screenshots/25-Leaver-Audit-Logs.png) |

### Phase 5 — Account Recovery

| ID | Evidence |
|---|---|
| 26 | [Account Recovery Snapshot Import](Screenshots/26-Account-Recovery-Snapshot-Import.png) |
| 27 | [Restored Account Validation](Screenshots/27-Restored-Account-Validation.png) |

### Phase 6 — Reporting and Final Validation

| ID | Evidence |
|---|---|
| 28 | [Task Scheduler Configuration](Screenshots/28-Task-Scheduler-Configuration.png) |
| 29 | [Scheduled Task Success](Screenshots/29-Scheduled-Task-Success.png) |
| 30 | [Generated Employee HTML Report](Screenshots/30-Generated-Employee-HTML-Report.png) |
| 31 | [Final JML Audit Logs](Screenshots/31-Final-JML-Audit-Logs.png) |
| 32 | [Final Security Group Validation](Screenshots/32-Final-Security-Group-Validation.png) |
| 33 | [CLIENT01 Mover Validation](Screenshots/33-CLIENT01-Mover-Validation.png) |

</details>

---

## Troubleshooting and Problem Solving

Several technical issues were encountered during implementation and validation.

| Issue | Troubleshooting Focus |
|---|---|
| Incorrect Active Directory account attributes | Reviewing employee properties and intended account configuration |
| PowerShell syntax and property errors | Reviewing command syntax and Active Directory property references |
| Incorrect Task Scheduler execution arguments | Reviewing task execution configuration and arguments |
| Domain authentication failure | Identifying domain controller availability as a dependency |
| Employee password and login issues | Password reset and account recovery |
| Incorrect audit ticket reference | Appending a correction entry while preserving the original audit history |

The project provided practical experience in identifying configuration issues, reviewing administrative commands, investigating authentication dependencies and validating corrective actions.

---

## Security Considerations

The following security practices were incorporated into the lab:

| Security Practice | Implementation |
|---|---|
| Departmental access management | Department-based security group membership |
| Access removal | Removal of obsolete group memberships during employee transfers |
| Password management | Temporary passwords and mandatory password changes at first logon |
| Account offboarding | Account disabling and departmental group removal |
| Change validation | Dry-run validation for key provisioning, group assignment and transfer operations |
| Auditability | Ticket-based logging of administrative activities |
| Audit history preservation | Correction entries appended without modifying original records |
| Account recovery | Export and restoration of selected account attributes and group memberships |
| Sensitive information protection | Credentials and account snapshots excluded from the repository |

Departmental security groups demonstrate the identity-side foundation for role-based access control. Actual file-share permissions and application-level authorisation were outside the scope of this project.

---

## Repository Layout

```text
active-directory-jml-automation/
│
├── README.md
├── index.html
│
├── Scripts/
│   ├── Config.ps1
│   ├── logging.ps1
│   ├── safety.ps1
│   └── Report.ps1
│
├── data/
│   ├── Joiners.csv
│   └── README.md
│
├── Reports/
│   └── EmployeeReport.html
│
├── logs/
│   └── Sample-Audit.log
│
├── docs/
│   ├── jml-workflow.svg
│   └── network-architecture.svg
│
└── Screenshots/
    └── 31 implementation and validation screenshots
```

| Directory | Description |
|---|---|
| `Scripts/` | Reusable PowerShell configuration, safety, logging and reporting scripts |
| `data/` | Simulated employee onboarding data and CSV documentation |
| `Reports/` | Generated HTML employee report |
| `logs/` | Sample ticket-based audit log |
| `docs/` | Project workflow and architecture diagrams |
| `Screenshots/` | Implementation and validation evidence |
| `index.html` | Interactive GitHub Pages project report |

---

## Lab Setup and Execution

### Prerequisites

- Oracle VirtualBox.
- Windows Server 2025 with Active Directory Domain Services and DNS.
- An operational Active Directory domain.
- A domain-joined Windows 11 workstation.
- Windows PowerShell with the Active Directory module.
- Appropriate administrative permissions.
- An isolated lab network.

### Setup Instructions

1. Configure the domain controller and client workstation using the infrastructure configuration documented above.
2. Create the organisational units and departmental security groups.
3. Copy the `Scripts/` and `data/` directories to a working folder on DC01.
4. Review and update `Scripts/Config.ps1` to match the domain, organisational unit paths and local file locations.
5. Review and run `Scripts/safety.ps1` to validate the lab safety guard.
6. Load `Scripts/logging.ps1` to make the reusable audit logging function available.
7. Review the simulated employee data in `data/Joiners.csv`.
8. Perform the Joiner, Mover, Leaver and Recovery operations in sequence.
9. Run `Scripts/Report.ps1` to generate the HTML employee report.
10. Configure Task Scheduler for daily report generation.
11. Validate account configuration, authentication and group membership from the client workstation.

### Execution Notes

The original implementation used Domain Admin privileges on DC01 within an isolated lab.

Production environments should use appropriately delegated permissions and follow organisational change management and security procedures.

The lifecycle operations were performed using individual PowerShell commands rather than standalone Joiner, Mover, Leaver and Recovery scripts.

This repository therefore provides reusable supporting scripts, sample data, reporting functionality and documented implementation evidence. It is not a complete one-command deployment package.

---

## Project Limitations

This project was completed in a simulated enterprise environment for practical learning and portfolio development.

- Employee lifecycle operations were performed through PowerShell commands supported by reusable configuration, safety, logging and reporting scripts.
- A fully integrated end-to-end JML automation application was not implemented.
- XML snapshots contain selected account attributes and group memberships. They are not full Active Directory backups.
- Scheduled reporting was verified through on-demand execution. Unattended daily execution was not independently tested.
- Actual file-share permissions and application-level access were not tested through the JML security groups.
- Validation was performed manually within the lab rather than through an automated testing framework.
- Production-scale performance, high availability and disaster recovery were outside the project scope.

These limitations distinguish the implemented and validated functionality from potential future improvements.

---

## Future Enhancements

Potential extensions to this project include:

- Develop standalone `Joiner.ps1`, `Mover.ps1`, `Leaver.ps1` and `Recovery.ps1` scripts.
- Implement a centralised lifecycle execution script.
- Add CSV schema validation and duplicate-account detection.
- Introduce structured exception handling and rollback procedures.
- Implement delegated administration using least-privilege permissions.
- Integrate departmental security groups with NTFS and file-share permissions.
- Implement automated PowerShell testing using Pester.
- Introduce centralised event logging and monitoring.
- Validate unattended scheduled report execution.
- Explore hybrid identity integration with Microsoft Entra ID.
- Integrate identity lifecycle requests with an IT service management platform.

These are proposed enhancements and are not represented as completed functionality.

---

## Skills Demonstrated

### Identity and Access Management

`Active Directory` `AD DS` `Identity Lifecycle Management` `Joiner-Mover-Leaver` `User Provisioning` `Account Offboarding` `Account Recovery` `Security Groups` `Organisational Units`

### Systems Administration

`Windows Server 2025` `Windows 11` `DNS` `Domain Authentication` `VirtualBox` `Task Scheduler`

### PowerShell and Automation

`PowerShell` `CSV Processing` `XML Export and Import` `Administrative Scripting` `Dry-Run Validation` `HTML Reporting`

### IT Support and Service Management

`Technical Troubleshooting` `Incident Management` `Service Requests` `Ticket-Based Audit Logging` `Password Management` `Access Management` `Technical Documentation`

### Professional Relevance

This project demonstrates practical skills relevant to:

- IT Support Officer
- Service Desk Analyst
- Desktop Support Officer
- Technical Support Analyst
- Identity and Access Management Support Analyst
- Access Management Officer
- Junior Systems Administrator

---

## Interactive Project Report

A browser-based project report is available through GitHub Pages, providing an additional way to explore the implementation and supporting evidence.

<div align="center">

### [View Interactive Project Report](https://github.com/Nion9/active-directory-jml-automation/blob/main/Reports/EmployeeReport.html)

</div>

---

## Author

**Minhajul Islam Nion**

Canberra, ACT, Australia

[![GitHub](https://img.shields.io/badge/GitHub-Nion9-181717?logo=github&logoColor=white)](https://github.com/Nion9)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Minhajul%20Islam%20Nion-0A66C2?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/nion007)

---

<div align="center">

**Active Directory · Identity Management · PowerShell · Enterprise IT Support**

*Designed, implemented, tested and documented in a simulated enterprise lab.*

*AussieTech Solutions is a fictional organisation. All employee identities, tickets and scenarios are simulated for educational and professional portfolio purposes.*

</div>
