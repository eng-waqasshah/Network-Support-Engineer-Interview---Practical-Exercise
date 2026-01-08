#                                          TASK REPORT

# Introduction to myself:

 My name is waqas Ali Shah. I am computer systems engineer and done my CCNA training from Corvite Rawalpindi. During performing this task i faced many challenges and i also solved it and find out its solution. as i already worked on  fortigate firewall. so many thing are easy for me in this task.Here i haven't used here static ip. i explianed every things i performed during this task is given below.  


# Introduction of  Tools  that using in this Task

 **VirtualBox:** A program that allows you to run multiple "guest" operating systems, like MikroTik RouterOS, simultaneously on a single physical Windows computer.
 
 **MikroTik and CHR Images:** MikroTik is a networking hardware/software company; the Cloud Hosted Router (CHR) is a version of their OS designed specifically for virtual machines.

 **WinBox:** A small, fast graphical utility used for managing MikroTik RouterOS through a visual interface instead of just the command line.
 
 **WSL (Windows Subsystem for Linux):** A feature of Windows that allows you to run a full Linux environment, like Ubuntu, directly on Windows without the overhead of a traditional VM.
 
 **Ansible:** An open-source automation tool used to remotely configure and manage network devices and servers by sending commands over SSH.
 
 **Ansible Playbook:** A script file (in YAML format) that contains a list of tasks for Ansible to execute automatically on your target devices.

 **RADIUS Configuration:** A networking protocol used to provide centralized Authentication, Authorization, and Accounting (AAA) for users connecting to a network service like a Hotspot.




 
## Steps Taken for STEP1:

**VirtualBox Installation**:I am using VMware workstation but for this task you mentioned the virtual box so i  Downloaded and installed the VirtualBox  to create the virtual environment.

**Image Acquisition**: Downloades the Cloud Hosted Router (CHR) .vdi and .ova files from MikroTik software page.

**VM Configuration**: I Created a new virtual machine instance and attached the CHR image as the primary hard disk.

**Network Interface Setup**:I Configured the network adapters  in VirtualBox one as 'Bridged' for external access and one as  'Internal' for a local lab environment.
**Checking**: I used the "ip address" print command in the terminal to verify that the router received an IP or not .

##Challenges encountered:
**Network Mismatching**: A common challenge is attempting to access the router using an incorrect IP range, firstly my pc and mikrotik has different ip addresses.so i assigned the the same range of ip address to pc and Mikrotik.

**Service Access**: Finding that the web interface (WWW) or API might be blocked by the firewall or disabled in the IP > Services menu, preventing Chrome from connecting even when the IP is correct.





## Steps Taken for STEP2:
**Winbox Connectivity**:I Downloaded winbox.exe and connected to the CHR instance using the Neighbors tab to discover its MAC and also with IP address.

**Firewall Navigation**:I Accessed the firewall menu by navigating to IP > Firewall and selecting the Filter Rules tab.

**Rule Configuration**:I Clicked the + (Add) button and configured the following sitting:

**General Tab**:I Set Chain to forward, Protocol to 6 (tcp), and Dst. Port to 443.

**General Tab Advanced**:I Entered the Dst. Address as 1.1.1.1.

**Action Tab**: Then I Selected the Action as drop to block the traffic.

**Documentation**:I Saved the configuration and took a screenshot of the "New Firewall Filter Rule" and titled Firewall.png.

##Challenges encountered
**No Specific Challanges are Faced**: Becuse i already worked on  fortigate firewall so policy making is almost the same . but there are some issues i faced is given below.
**Chain Selection**: A common challenge is choosing between the input and forward chains. Using input would only block traffic directed at the router itself, while forward is required to block traffic passing through the router to the internet (like reaching 1.1.1.1).
**HTTPS Persistence**: Because port 443 uses HTTPS, browsers may attempt to use cached versions of a site or alternative protocols (like QUIC/UDP port 443), which a simple TCP rule might not immediately stop without clearing the browser cache.




## Steps Taken for STEP3:
**Linux installition** FOR Ansible setup we need a linux OS so for that i installed WSL(Windows Subsystem for Linux) on my leptop for this i have done some configuration in my leptop  .During this installition i got help from google and Chat gpt at some points like (linux commands for installition of wsl and Ansible.  

**Feature Activation**: I Opened the Windows Command Prompt as Administrator and executed the :wsl --install" command to enable the Windows Subsystem for Linux and the Virtual Machine.

**Ubuntu Setup**:I Downloaded and initialized the default Linux distribution (Ubuntu) from the Microsoft Store to act as the host for Ansible.

**Updating the wsl**: Created a Linux user profile and updated the package repository using sudo apt update to prepare for software installation.

**Ansible Deployment**: Installed the Ansible package within the WSL terminal using the command ""sudo apt install ansible"", and for verifying the installation with ansible --version.

**Inventory & Playbook Creation**: Defined the CHR’s IP address  in an inventory file and authored RADIUS.yml using the "community.routeros".command.

**Task Definition**: Configured the playbook to execute /radius add address=35.227.71.209 secret=testing123 service=hotspot, ensuring the parameters matched the requirements exactly.

**Connectivity Fix**: Resolved the ping issues by ensuring the MikroTik CHR was on a Bridged Adapter that shared the same network space as the WSL virtual interface.

**Execution & Validation**: Ran the playbook using ansible-playbook -i inventory RADIUS.yml and verified the results by checking the RADIUS menu in WinBox.

**Taking Screen Short** from at last i took a screen short from Ansible after running the playbook and name the screenshot Ansible.png.and also from Winbox showing the successfully set-up RADIUS client and name the screenshot RADIUS.png.


##Challenges encountered:
**Cross-Environment Connectivity**: The haviest challenge was establishing a stable connection between the WSL instance and the Windows CMD, and the MikroTik CHR inside VirtualBox.

**WSL connetivety**: AS WSL  operates on its own virtualized network, it cannot always "see" the VirtualBox host-only or bridged adapters by default, requiring specific routing or firewall adjustments on the Windows host.

**Firewall Interference**: Windows Defender  firewalls often blocK ICMP (ping) traffic between the virtual interfaces, which initially prevented Ansible from reaching the MikroTik management IP.





## Steps Taken for Step 5:

**Hardware Virtualization**: Shut down the CHR instance to make changes the VirtualBox settings, adding Adapter 2 and setting it to "Internal Network" to simulate a local LAN for Hotspot users.

**Interface Initialization**: Powered on the router and verified the new interface appeared as ether2 using the " /interface print" command.

**Hotspot Setup**: I Used the "ip hotspot setup" command or the WinBox Hotspot Wizard on ether2, configuring the IP pool, DHCP server, and DNS settings.

**Configuration Export**: At the end I Executed the command "/export file=chr.rsc" to generate a script containing all current router settings, including the new Hotspot and firewall rules.

## Challenges Encoutered:

**Network Reachability**: At the last the big challenge was the  inability to ping between WSL, the Windows host, and the CHR. This was caused by WSL 2's virtual network isolation and required adjusting Windows Firewall rules to allow ICMP traffic across virtual adapters.

**DNS Conflicts**: Ensuring the Hotspot DNS name (e.g., hotspot.local) did not conflict with the Windows host's resolution while testing from the PC’s browser.





## References
* MikroTik Documentation (RouterOS v7)
* Ansible for Network Automation Guide
* Google
* chat gpt (using for linux commonds)
