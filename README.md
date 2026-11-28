Welcome to the basic web application scanner. This tool provides basic scanning on websites using
Dig, Nmap, Curl, and Subfinder. This is for an assignment in my IS310 class.

Creators: Taft Dempsey

Introduction:
Many organizations use websites for many reasons, including marketing and handling information. Today, many organizations hire software engineers to design websites that work effectively and efficiently. However, just because a website meets these requirements does not mean a website is secure from a cyber security standpoint. Some of the best tools for maintaining secure websites include keeping website applications secure during the designing phase and performing penetration tests and scans on your websites to detect and patch vulnerabilities. 

Solution: 
After the script runs, the report is saved to a .txt file for analysis. The report prints out the information that the script finds per website. For example, if the Nmap scan found that the website has a lot of open ports that do not need to be open, then the website administrator may realize they need to shut down the extra open ports for system hardening. The report file varies per website. 

Usage Steps:

Step 1: Update and Install the Requirements

sudo apt update
sudo apt install dnsutils curl subfinder nmap

Step 2: Make the Script Executable

chmod +x Bash_Project.sh

Step 3: Run a Basic Scan

bash Bash_Project.sh <example.com>

Step 4: Higher Level Scan with Nmap (make sure you have permission first)

bash Bash_Project.sh <example.com> --authorized-nmap

Step 5: Look at Results

The script outputs the report to a file called report_<example.com>.txt

Important Note: Make sure you have permission to perform step 4 for doing an nmap scan on a website.


