# LM6 Lab

## Task 1 - Windows Services

Total Services: 235

Running Services: 97

Stopped Services: 139

Example Services:
- Work Station
- Offline Files
- Windows Event Logs

## Task 2 - Running Processes

Top CPU Process:
- Name: TiWorker
- CPU Time: 135.64 seconds

Top Memory Process:
- Name: Code
- Memory (WS): 396,936 KB

 ## Task 3 - Event Logs

Error Event:
- Event ID: 1040
- Event Level: Error
- Description: Pre-attestation health checks confirm a critical component has failed.

Warning Event:
- Event ID: 10016
- Event Level: Warning
- Description: The application-specific permission settings do not grant Local Activation permission.

- Event logs help administrators identify errors, warnings, and other system events that may affect computer performance or security. By reviewing logs, administrators can troubleshoot problems, monitor system health, and identify issues before they become serious.

## Task 4 - Scheduled Tasks

Total Scheduled Tasks: 203

Task 1:
- Name: WinSAT
- State: Ready

Task 2:
- Name: Cellular
- State: Ready

Task 3:
- Name: Logon
- State: Ready

- Scheduled tasks allow Windows to automatically perform routine administrative and maintenance activities without requiring user intervention. Examples include checking for updates, running system diagnostics, performing backups, and collecting performance data. Scheduled tasks help ensure that important operations occur consistently and on time, improving system reliability and reducing the workload on administrators.

- ## Task 5 - Service Inventory Report

Created services.csv successfully.

File Location:
C:\Windows\system32\services.csv

File Size:
8187 bytes

Exporting information to a CSV file allows administrators to store and analyze data outside of PowerShell. CSV files can be opened in Microsoft Excel, imported into databases, or shared with other team members for reporting purposes. Creating service inventory reports makes it easier to document system configurations, track changes over time, and perform audits of server environments.

## Task 6 - Windows Health Script

Script Purpose:
The script performs a Windows health audit by collecting information about services, processes, event logs, and scheduled tasks.

Commands Included:
- Get-Service
- Get-Process
- Get-WinEvent
- Get-ScheduledTask
- Out-File
- Sort-Object
- Select-Object

Potential Future Improvements:
- Add error handling
- Export reports to CSV and HTML formats
- Email reports automatically
- Monitor disk space and memory usage

- # Windows Health Summary

## Services

The system contains 235 services. Of these, 97 services are currently running and 139 services are stopped. The service configuration appears normal for a Windows server because many services are designed to remain stopped until they are needed.

## Processes

The process using the most CPU resources was TiWorker with 135.64 seconds of CPU time. The process using the most memory was Visual Studio Code (Code), which was using approximately 396,936 KB of memory. These processes did not appear to indicate a critical system problem.

## Event Logs

A review of the System event log identified both warning and error events. The warning event was Event ID 10016, which indicated a permissions-related DCOM issue. The error event was Event ID 1040, which reported that a pre-attestation health check detected a critical component failure. Event logs provide important information for troubleshooting and monitoring system health.

## Recommendations

1. Continue monitoring Event ID 1040 to determine whether the reported component failure affects server operations.
2. Regularly review Windows event logs and scheduled tasks to identify potential issues before they cause service interruptions.

The purpose of the Windows health-check script is to automate the collection of important system information for troubleshooting and monitoring. The script gathers service information, process information, recent error and warning events, and scheduled task information. By generating a report automatically, administrators can save time, improve consistency, and quickly identify potential issues. Future improvements could include adding error handling, monitoring additional system resources such as disk space and memory utilization, and automatically emailing reports to administrators. 

Using PowerShell to perform a Windows health audit allows administrators to collect large amounts of system information quickly and consistently. Reviewing services, processes, event logs, and scheduled tasks helps identify potential problems before they impact users. Automating these tasks with scripts improves efficiency, reduces manual effort, and provides a repeatable process that can be used across multiple systems.
