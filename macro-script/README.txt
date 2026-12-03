In this folder you can find a powershell profile (.ps1) and python script (.py)
These allow you to run a single powershell command which adds the tool measurement macro to all .nc files in the desired haas input folder.

1. Powershell profile (.ps1 file) goes in:
C:\Users\<YOUR-USERNAME>\Documents\WindowsPowerShell\

2. Python script (.py file) goes in each machine input folder.

3. Make sure python is installed on the computer.
I recommend using the "python install manager" from the microsoft store.

4. In powershell, run the following command to enable custom functions:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

4. Now you can use the commands in powershell:
addmacro 5
addmacro 6
