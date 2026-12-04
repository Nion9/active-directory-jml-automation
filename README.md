<div align="center">

# Active Directory Identity Lifecycle (JML) and PowerShell Automation

**Joiner. Mover. Leaver. Recovered.**
A small enterprise built in VirtualBox for a fictional Australian company, AussieTech Solutions.

![Windows Server 2025](https://img.shields.io/badge/Windows%20Server-2025-0078D4?logo=windows&logoColor=white)
![Active Directory](https://img.shields.io/badge/Active%20Directory-DS-34e3b0)
![PowerShell](https://img.shields.io/badge/PowerShell-automation-5391FE?logo=powershell&logoColor=white)
![VirtualBox](https://img.shields.io/badge/VirtualBox-lab-183A61?logo=virtualbox&logoColor=white)
![Checks](https://img.shields.io/badge/checks-11%2F11%20passed-brightgreen)

[Interactive report](index.html) | [Screenshots](#evidence) | [Limits](#what-this-does-not-prove)

</div>

---

## At a glance

| 6 | 4 | 11 | 31 |
|:-:|:-:|:-:|:-:|
| accounts provisioned | lifecycle processes | checks passed | screenshots |

The project covers CSV-based onboarding, department OUs and security groups, transfers, offboarding, account recovery, ticket-based audit logs and a scheduled HTML report. Windows 11 (CLIENT01) was used to check domain sign-in and group membership.

## The lifecycle

```mermaid
flowchart LR
    CSV[Joiners.csv] -->|New-ADUser| J(Joiner)
    J --> A[Active in department OU and group]
    A -->|HR to IT| M(Mover)
    M --> A
    A -->|snapshot, disable, remove group| L(Leaver)
    L --> D[Disabled-Users OU]
    D -->|import snapshot, reset password, enable| R(Recovery)
    R --> A
    A -.-> REP[[Daily HTML report, 9:00 AM]]
```

## Lab architecture

```mermaid
flowchart TB
    subgraph VBox[Oracle VirtualBox - ITLAB internal network 192.168.50.0/24]
        DC[DC01<br/>Windows Server 2025<br/>AD DS + DNS<br/>192.168.50.10]
        CL[CLIENT01<br/>Windows 11<br/>192.168.50.20]
    end
    CL <-->|domain sign-in, group checks| DC
```

| Component | Configuration |
|---|---|
| Organisation | AussieTech Solutions (fictional) |
| Domain | `corp.example.test` |
| Domain controller | DC01, Windows Server 2025, AD DS and DNS |
| Workstation | CLIENT01, Windows 11 |
| Network | ITLAB internal network, `192.168.50.0/24` (DC01 `.10`, CLIENT01 `.20`) |

**Active Directory structure**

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

## What I did

<details open>
<summary><b>1. Joiner: onboarding</b></summary>

- Created six simulated employee accounts using CSV-based PowerShell commands.
- Placed each in its department OU and security group.
- Set temporary passwords and forced a change at first logon.
- Recorded every onboarding in the audit log.

</details>

<details>
<summary><b>2. Mover: JML002, Emma Brown, HR to IT</b></summary>

- Updated department and job title, and moved the account to the IT OU.
- Removed the HR group and added the IT group.
- Validated the new membership from CLIENT01.

</details>

<details>
<summary><b>3. Leaver: JML003, Noah Taylor</b></summary>

- Exported attributes and group memberships to an XML snapshot.
- Disabled the account, removed the department group and moved it to Disabled-Users.
- Logged the operation.

</details>

<details>
<summary><b>4. Account recovery</b></summary>

- Imported the saved snapshot, restored OU placement and group membership.
- Reset the password, re-enabled the account and verified the result.

</details>

<details>
<summary><b>5. Audit logging</b></summary>

A reusable logging function records timestamp, action, ticket reference and description. When an entry was wrong I added a correction line instead of editing the original.

```text
12:31:46 | Administrator | REQ001 | MOVER      | JML002 transfered from HR to IT
12:34:46 | Administrator | REQ007 | CORRECTION | JML002 Mover ticket should be REQ007, not REQ001
13:20:48 | Administrator | REQ008 | LEAVER     | JML003 offboarded
19:45:03 | Administrator | INC003 | RESTORE    | JML003 restored to Finance
```

Spelling in the log is exactly as it appeared in the lab. Full file: [`logs/Sample-Audit.log`](logs/Sample-Audit.log).

</details>

<details>
<summary><b>6. Automated reporting</b></summary>

A reusable PowerShell script reads employees from Active Directory and writes a formatted HTML report (employee details, department, status, summary counts). Task Scheduler runs it daily at 9:00 AM. I confirmed it works by triggering the task manually and checking the task result and the report's modified time.

</details>

## Final employee status

| ID | Employee | Department | Status |
|---|---|---|---|
| JML001 | Oliver Smith | IT | Active |
| JML002 | Emma Brown | IT | Active |
| JML003 | Noah Taylor | Finance | Active |
| JML004 | Amelia White | Sales | Active |
| JML005 | Lucas Harris | Operations | Active |
| JML006 | Mia Clark | Management | Active |

## Testing and validation

| Check | Result |
|---|---|
| Employee account provisioning | ✅ Passed |
| Departmental group assignment | ✅ Passed |
| Employee transfer | ✅ Passed |
| Previous group removal | ✅ Passed |
| Employee account disabling | ✅ Passed |
| Account attribute and membership recovery | ✅ Passed |
| Audit log generation | ✅ Passed |
| HTML report generation | ✅ Passed |
| Scheduled task execution on demand | ✅ Passed |
| Client domain authentication | ✅ Passed |
| Client security group validation | ✅ Passed |

## Evidence

<table>
<tr>
<td align="center"><a href="Screenshots/04-JML-Organisational-Units.png"><img src="Screenshots/04-JML-Organisational-Units.png" width="260"></a><br><sub>OU structure</sub></td>
<td align="center"><a href="Screenshots/12-Bulk-Employee-Provisioning.png"><img src="Screenshots/12-Bulk-Employee-Provisioning.png" width="260"></a><br><sub>Bulk provisioning</sub></td>
<td align="center"><a href="Screenshots/31-Final-JML-Audit-Logs.png"><img src="Screenshots/31-Final-JML-Audit-Logs.png" width="260"></a><br><sub>Final audit log with correction</sub></td>
</tr>
<tr>
<td align="center"><a href="Screenshots/24-Leaver-Disabled-OU-Validation.png"><img src="Screenshots/24-Leaver-Disabled-OU-Validation.png" width="260"></a><br><sub>Leaver in Disabled-Users</sub></td>
<td align="center"><a href="Screenshots/29-Scheduled-Task-Success.png"><img src="Screenshots/29-Scheduled-Task-Success.png" width="260"></a><br><sub>Scheduled task result</sub></td>
<td align="center"><a href="Screenshots/33-CLIENT01-Mover-Validation.png"><img src="Screenshots/33-CLIENT01-Mover-Validation.png" width="260"></a><br><sub>Mover check from CLIENT01</sub></td>
</tr>
</table>

<details>
<summary>All 31 screenshots</summary>

| Phase | Files |
|---|---|
| Setup | [01](Screenshots/01-VirtualBox-Lab-Environment.png) · [02](Screenshots/02-DC01-Server-Configuration.png) · [03](Screenshots/03-Project-Folder-Structure.png) · [04](Screenshots/04-JML-Organisational-Units.png) · [05](Screenshots/05-Department-Security-Groups.png) · [06](Screenshots/06-PowerShell-Safety-Guard-Validation.png) · [07](Screenshots/07-PowerShell-Logging-Script.png) |
| Joiner | [08](Screenshots/08-Employee-CSV-Data.png) · [09](Screenshots/09-First-Employee-Provisioning-Dry-Run.png) · [10](Screenshots/10-First-Employee-AD-Validation.png) · [11](Screenshots/11-Bulk-Onboarding-Dry-Run.png) · [12](Screenshots/12-Bulk-Employee-Provisioning.png) · [13](Screenshots/13-Employee-Group-Assignment-Dry-Run.png) · [14](Screenshots/14-Employee-Account-Activation.png) · [15](Screenshots/15-Joiner-Audit-Logs.png) |
| Mover | [16](Screenshots/16-Mover-Before-Transfer.png) · [17](Screenshots/17-Mover-OU-Transfer-Dry-Run.png) · [18](Screenshots/18-Mover-Security-Group-Update.png) |
| Leaver | [21](Screenshots/21-Leaver-Account-Snapshot.png) · [22](Screenshots/22-Leaver-Account-Disabled.png) · [23](Screenshots/23-Leaver-Group-Removal.png) · [24](Screenshots/24-Leaver-Disabled-OU-Validation.png) · [25](Screenshots/25-Leaver-Audit-Logs.png) |
| Recovery | [26](Screenshots/26-Account-Recovery-Snapshot-Import.png) · [27](Screenshots/27-Restored-Account-Validation.png) |
| Report and final checks | [28](Screenshots/28-Task-Scheduler-Configuration.png) · [29](Screenshots/29-Scheduled-Task-Success.png) · [30](Screenshots/30-Generated-Employee-HTML-Report.png) · [31](Screenshots/31-Final-JML-Audit-Logs.png) · [32](Screenshots/32-Final-Security-Group-Validation.png) · [33](Screenshots/33-CLIENT01-Mover-Validation.png) |

</details>

## Troubleshooting

- Incorrect Active Directory account attributes.
- PowerShell syntax and property errors.
- Wrong Task Scheduler execution arguments.
- Domain sign-in failing because the domain controller was offline.
- Employee password reset and login recovery.
- Audit log corrections and ticket reference checks.

## Security considerations

- Role-based access through security groups.
- Temporary passwords with a forced change at first logon.
- Accounts disabled at offboarding and obsolete group memberships removed.
- Ticket-based audit logging.
- Credentials and account snapshots are kept out of this repository.

## What this does not prove

> This was a simulated environment. Lifecycle actions were PowerShell commands backed by reusable configuration, logging and reporting scripts. There is no fully integrated end-to-end JML application.

- XML snapshots keep selected attributes and group memberships. They are not a full Active Directory backup.
- The scheduled task was verified on demand. The unattended daily run, and real file-share access through the JML groups, were not tested.

## Skills demonstrated

`Active Directory` · `Identity and access management` · `Joiner, Mover, Leaver` · `Role-based access control` · `PowerShell` · `Windows Server` · `Windows 11 troubleshooting` · `Provisioning and recovery` · `Incident and service requests` · `Audit logging` · `Automated reporting` · `Technical documentation`

Relevant to IT Support, Service Desk, Desktop Support and Junior Systems Administrator roles.

## Repository layout

```text
index.html      interactive report (GitHub Pages)
Screenshots/    evidence, sensitive identifiers redacted
Scripts/        PowerShell scripts
Reports/        generated HTML employee report
logs/           sample audit log
docs/           diagrams
data/           Joiners.csv
```

## Author

**Minhajul Islam Nion**, Canberra · [GitHub](https://github.com/Nion9) · [LinkedIn](https://www.linkedin.com/in/nion007)

*AussieTech Solutions is a fictional organisation. All employee identities and scenarios are simulated for education and portfolio use.*
