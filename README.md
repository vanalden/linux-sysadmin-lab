# Linux SysAdmin Lab (Client-Server Infrastructure)

Virtualized mini-infrastructure built in VirtualBox featuring an Ubuntu Server (`lab-srv`) and a Linux Mint client (`sysop-VirtualBox`) on an isolated internal network (`192.168.100.0/24`).

## Network Architecture
- **Server (`lab-srv`)**: `192.168.100.10` (Ubuntu Server)
- **Client (`sysop-VirtualBox`)**: `192.168.100.20` (Linux Mint)

## Key Implementations
- **Static Networking**: Configured static private IP addressing over an isolated VirtualBox internal network (`intnet`).
- **SSH Hardening**: Set up key-based authentication, disabled root login (`PermitRootLogin no`), and disabled password authentication (`PasswordAuthentication no`).
- **Firewall (`UFW`)**: Enabled host-based firewall with explicit rules allowing only SSH and HTTP traffic.
- **Web Server (`Nginx`)**: Deployed and customized an Nginx web server accessible from the client machine.
- **Automated Backups**: Created an executable Bash script (`scripts/backup_site.sh`) to archive `/var/www/html` into timestamped `.tar.gz` backups.
