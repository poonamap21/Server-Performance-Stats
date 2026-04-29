# Server-Performance-Stats

A bash script to analyze and display basic server performance statistics.

## Overview

`server-stats.sh` is a lightweight bash script that provides a comprehensive overview of your system's performance metrics. It displays CPU usage, memory consumption, disk usage, user login information, and identifies the top resource-consuming processes.

## Features

- **System Information**: OS details, system uptime, and load average
- **User Details**: Currently logged-in users and failed login attempts
- **Resource Usage**: 
  - CPU usage percentage
  - Memory usage (free vs. used with percentages)
  - Disk usage (free vs. used with percentages)
- **Process Monitoring**:
  - Top 5 processes by CPU usage
  - Top 5 processes by memory usage
- **Color-coded Output**: Easy-to-read formatted output with colors

## Usage

### Prerequisites

This script requires:
- Bash shell
- Standard Linux utilities: `uptime`, `who`, `lastb`, `top`, `free`, `df`, `ps`

### Running the Script

```bash
chmod +x server-stats.sh
./server-stats.sh
```

Or run it directly with bash:

```bash
bash server-stats.sh
```

## Output Sections

1. **CPU Details**
   - OS Information
   - System Uptime
   - Load Average

2. **User Details**
   - Currently logged-in users
   - Failed login attempts

3. **Resource Details**
   - Total CPU usage percentage
   - Total memory usage (free/used)
   - Total disk usage (free/used)
   - Top 5 processes by CPU usage
   - Top 5 processes by memory usage

## Example Output

The script displays color-formatted sections with:
- Green text for labels and detailed information
- Yellow text for section headers
- Cyan text for section separators

## Requirements

- Linux-based system
- Root/sudo access (for some commands like `lastb` for failed login attempts)

## Notes

- The script uses `top -bn1` to get instantaneous CPU usage
- Memory and disk calculations include percentage metrics
- Process listings are limited to top 5 for readability


## Project URL
Find the project requirements here: https://roadmap.sh/projects/server-stats
