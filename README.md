# -Linux-User-Group-Management-Automation-Script
📌 Overview

This project is a Bash shell script that automates common Linux system administration tasks such as creating users, deleting users, managing groups, and setting password expiry policies.

It provides a menu-driven interface, making it easier for system administrators to perform repetitive tasks quickly and safely.

⸻

⚡ Features
	•	👤 User Management
	•	Create new users (with or without group assignment)
	•	Delete existing users (with home directory)
	•	👥 Group Management
	•	Create new groups
	•	Delete existing groups
	•	🔑 Password Policy Management
	•	Set password expiry for users
	•	🛡️ Safe Execution
	•	Checks if user/group already exists before creation/deletion
	•	Prevents errors with proper condition handling

⸻

🛠️ Technologies Used
	•	Linux (RHEL / CentOS / Ubuntu compatible)
	•	Bash Shell Scripting
	•	Core Linux commands:
	•	useradd, userdel
	•	groupadd, groupdel
	•	id, getent
	•	chage
