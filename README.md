# Network Presence Monitoring Script

Bash script that automates network device detection and presence monitoring using MAC addresses.

## Features

- Performs network discovery using Nmap
- Extracts detected MAC addresses and IP addresses
- Compares detected devices with a predefined MAC/user list
- Generates timestamped presence reports
- Automatically creates the required report directory

## How it works

The script scans the network and collects active devices.  
The detected MAC addresses are compared with a list of registered users.  
A report is generated showing which users are present or absent.

Example output:

```text
user1 - ✅ Presente
user2 - ❌ Ausente
user3 - ✅ Presente
