# 👥 Automated Linux User Onboarding & Security Script

## 📌 Project Overview
In enterprise environments, manual user account creation is a bottleneck and a significant security risk. I developed this automated Bash script to streamline the onboarding process for new users on Linux servers. The script strictly enforces security policies by validating root privileges, dynamically generating cryptographically secure passwords (via SHA256), and mandating password rotation upon the user's first SSH login.

## ✨ Key Features
* **Root Privilege Check:** Failsafes built-in to ensure only authorized administrators can execute the script.
* **Dynamic Account Creation:** Accepts dynamic inputs (username and descriptions/comments) via command-line arguments.
* **Auto-Password Generation:** Replaces weak, manually typed passwords with 12-character randomized strings utilizing `date` and `sha256sum` hashes.
* **Security Compliance (Zero-Trust):** Utilizes `passwd -e` to force the newly created user to change their password immediately upon their first login.

## 🧠 Technical Logic & Breakdown

| Code Logic | Technical Driver (The Why) | Strategic Purpose (Goal) | Understanding & Working |
| :--- | :--- | :--- | :--- |
| `[[ "${UID}" -ne 0 ]]` | Regular users cannot and should not create accounts. | **Security Check** | Checks if the user ID is 0 (Root). If not, it gracefully exits to prevent unauthorized access. |
| `shift` Command | We need to programmatically separate the Username from the Description arguments. | **Data Processing** | Removes the first argument (Username) from the array, so all remaining arguments (`$@`) correctly form the Comment string. |
| `$(date...sha256sum)` | Manual passwords are weak, predictable, and slow to issue. | **Automation & Cryptography** | Creates a highly secure, randomized 12-character string. |
| `useradd -c ... -m` | The core OS binary to register a user entity. | **Account Creation** | `-c` appends the metadata/description to `/etc/passwd`; `-m` generates the user's isolated `/home/user` directory. |
| `[[ "${?" -ne 0 ]]` | System commands can fail (e.g., if a user already exists). | **Error Handling** | Checks the "Exit Status" of the previous command. If it is non-zero, it traps the error and halts execution. |
| `passwd -e` | The admin knows the initially generated password, creating a security risk. | **Security Policy** | Marks the temporary password as "Expired". The OS intercepts the user's first login and forces a mandatory password reset. |

## 🚀 Execution Steps

**1. Set Execution Permissions:**
Make the script executable for the system:
```bash
chmod +x add_local_user.sh
2. Execute with Sudo/Root:
Provide the required arguments (Username followed by the Description):

sudo ./add_local_user.sh ali Junior DevOps Engineer

3. Expected Console Output:
The script successfully returns the credentials for the user to securely log in:

username: ali
password: 8f2a9c4b1e... 
host: ip-172-31-xx-xx

4. Verify User Creation:
Confirm the user identity and group allocations within the OS:

id ali
# Output: uid=1001(ali) gid=1001(ali) groups=1001(ali)

Built with 💻 by Muhammad Ali | Cloud Computing & DevOps Enthusiast



