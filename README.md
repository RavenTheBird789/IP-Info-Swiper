# IP Info Swiper ℹ️🔍
Python script that uses the ipwho.is and Google Maps API's to pull information about a given IP Address and return it to the user

![Alt text](images/Screenshot_20260809_192758_Termux.jpg)

Requirements:

* Ensure the latest version of python in installed in your terminal (python 3.9+)

Recommendations:
* Use a VPN while using this tool (Proton or Mullvad are encouraged)
* Enable TOR in your terminal
* Run proxychains4 while executing the software (This comes pre-installed with Kali-Linux)

Installation & setup

```bash
git clone https://github.com/RavenTheBird789/IP-Info-Swiper
cd IP-Info-Swiper
python3 -m venv env
source env/bin/activate
pip install -r requirements.txt
```

To run

```bash
python3 ip_info.py
```

Optional shortcut

```bash
alias ipinfo="python3 ip_info.py"
```

Global Execution (Optional)

* Alternatively, you can run the program globally by simply typing "ipinfo" from anywhere in your terminal, follow these steps (For macOS and Linux):
  1. Make the file executable by typing "chmod +x ip_info.py" in your terminal
  2. Copy the file to a new name using "cp ip_info.py ipinfo" then make that executable too with "chmod +x ipinfo"
  3. Create a local bin folder if you don't already have one using "mkdir -p ~/.local/bin"
  4. Move the file into it using "mv ipinfo ~/.local/bin/"
  5. Make sure that folder is in your PATH by adding "export PATH="HOME/.local/bin:PATH"" to your ~/.bashrc (or ~/.zshrc if you use zsh)
  6. Reload your terminal config using "source ~/.bashrc" (or ~/.zshrc)
  7. Type "ipinfo" from anywhere to run the program

* For Windows
  1. Make sure Python is added to your PATH (check by typing "python --version" in Command Prompt. If it shows a version number, you're set)
  2. Create a folder to hold your global scripts, such as "C:\Scripts" (You can make this anywhere, just don't forget the path)
  3. Copy "ip_info.py" into that folder and rename the copy "ipinfo.py"
  4. In the same folder, create a new text file named "ipinfo.bat"
  5. Open "ipinfo.bat" in Notepad and add this single line "@python "%~dp0ipinfo.py" %*"
  6. Save and close the file
  7. Add your folder to your PATH: press the Windows key, search "Environment Variables", click "Edit the system environment variables", click "Environment Variables", under "User variables" select "Path", click "Edit", click "New", then paste in your folder path (e.g. "C:\Scripts")
  8. Click OK on all the windows to save
  9. Close and reopen Command Prompt or Powershell
  10. Type "ipinfo" from anywhere to run the program

Notes:

* The geolocation of the given IP address returned to the user (displayed via latitude and longitude) may not be 100% accurate
* If the users input when prompted for an IP address is an empty string, then the ipwho.is API will return the corresponding data for the IP address of the user's device
* If you exceed the rate limit (1,000 requests per day per client IP address), further requests will return HTTP 429 (Too Many Requests). Access will be restored automatically after 24 hours (Read additional documentation for the ipwho.is API at https://ipwhois.io/documentation for further details)

Updates:
* Built-in python os library utilized to document findings from IP Addresses locally
* Main menu included which presents users with different options via the CLI
* Bash and PowerShell scripts (Depending on the users OS) added to delete text files containing locally documented IP Intelligence findings at the users discretion
