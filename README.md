# Active Directory and Splunk Security Monitoring Lab

## Overview

This project is a home lab that combines Windows Active Directory administration with Splunk security monitoring.

I built a Windows Server Active Directory domain, created users and departmental Organizational Units, joined a Windows 11 client to the domain, and used PowerShell to automate user creation.

I then installed Splunk Enterprise and the Splunk Universal Forwarder to collect Windows Security Event Logs from the domain-joined client. I created searches, alerts, and a dashboard to monitor successful and failed authentication activity.

## Technologies Used

- Windows Server
- Windows 11
- Active Directory Domain Services
- DNS
- PowerShell
- Oracle VirtualBox
- Splunk Enterprise
- Splunk Universal Forwarder
- Windows Security Event Logs

## Active Directory Environment

Domain:

`muazlab.local`

Departments:

- Engineering
- Finance
- HR

Test users were created using a CSV file and PowerShell automation.

## Splunk Monitoring

Windows Security logs from `WIN-CLIENT01` were forwarded to Splunk Enterprise.

Important Windows Security Event IDs used:

- 4624 - Successful logon
- 4625 - Failed logon

A detection was created to identify accounts with multiple failed login attempts within a five-minute period.

## Project Screenshots

### Active Directory Organizational Unit Structure

![Active Directory Organizational Unit Structure](screenshots/01-Active-Directory-Organizational-Unit-Structure.png)

### Active Directory Engineering Department Users

![Active Directory Engineering Department Users](screenshots/02-Active-Directory-Engineering-Department-Users.png)

### Active Directory Department Security Groups

![Active Directory Department Security Groups](screenshots/03-Active-Directory-Department-Security-Groups.png)

### Windows Client Active Directory Domain Connection

![Windows Client Active Directory Domain Connection](screenshots/04-Windows-Client-Active-Directory-Domain-Connection.png)

### PowerShell Automated Active Directory User Creation

![PowerShell Automated Active Directory User Creation](screenshots/05-PowerShell-Automated-Active-Directory-User-Creation.png)

### Splunk Multiple Failed Windows Login Detection

![Splunk Multiple Failed Windows Login Detection](screenshots/06-Splunk-Multiple-Failed-Windows-Login-Detection.png)

### Splunk Windows Authentication Monitoring Dashboard

![Splunk Windows Authentication Monitoring Dashboard](screenshots/07-Splunk-Windows-Authentication-Monitoring-Dashboard.png)

## What I Learned

- How to deploy and configure Active Directory
- How to create Organizational Units, users, and security groups
- How to join a Windows workstation to a domain
- How to automate Active Directory user creation with PowerShell and CSV files
- How Windows authentication generates security events
- How to install and configure Splunk Enterprise
- How to configure a Splunk Universal Forwarder
- How to forward Windows Security logs into Splunk
- How to write SPL searches
- How to filter noisy Windows system accounts
- How to create threshold-based authentication detections
- How to create Splunk alerts and dashboards
- How to troubleshoot networking, DNS, firewall, and log-forwarding issues

## Future Improvements

- Account lockout detection
- Privileged account monitoring
- Active Directory change monitoring
- PowerShell activity monitoring
- Additional endpoints
- More advanced Splunk alerts and dashboards
- MITRE ATT&CK mapping
