# AWS Windows EC2 Problems

### Commands For PowerShell
> - Windows Server resourcemonitor: `resmon.exe`            
> - Windows Server RDP: `mstsc`        
> - powershell version: `$PSVersionTable.PSVersion or` `Get-Variable | where {$_.Name -Like '*version*'} | %{$_[0].Value}` or for PowerShell 7: `pwsh -v`               
> - Read file in powershell: `type \Windows\TEMP\5217e2b6-19da-4383-a640-11596944d2c3\msi.log`              
> - Uninstall software with powershell: `Uninstall-Package -Name "Amazon SSM Agent"`                
> - Get item from registry: `Get-ItemProperty 'HKLM:SYSTEM\CurrentControlSet\Services\AmazonSSMAgent\'`                  
> - Set correct property: `New-ItemProperty -Path HKLM:SYSTEM\CurrentControlSet\Services\AmazonSSMAgent -Name Version -Value 3.3.418.0 -Force`         
> - SSM Agent version in powershell: `& "C:\Program Files\Amazon\SSM\amazon-ssm-agent.exe" -version`                         
> - Restart SSM Agent version in powershell: `Restart-Service AmazonSSMAgent`               


### Re_run 'AWS-RunPatchBaseline'
> **In the AWS console check run document: `AWS-RunPatchBaseline` and then check output, you can rerun it.**


### Re_run 'AWS-UpdateSSMAgent'
> **In the AWS console select the instance in FleetManager then check nodeActions/tools/Execute run document: `AWS-UpdateSSMAgent` and then check output.**


### Examples File Transfer
> Fast:
> `Start-BitsTransfer -Source "https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/windows_amd64/AmazonSSMAgentSetup.exe" -Destination "$env:USERPROFILE\Desktop\AmazonSSMAgentSetup.exe"`
>
> Slow:
> `Invoke-WebRequest -Uri "https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/windows_amd64/AmazonSSMAgentSetup.exe" -OutFile "$env:USERPROFILE\Desktop\AmazonSSMAgentSetup.exe"`

### Check SSM diagnostics with ssm-cli and powershell: 
```shell
cd "C:\Program Files\Amazon\SSM"

.\ssm-cli.exe get-diagnostics --_output table 
.\ssm-cli.exe get-instance-information
```


### Collect compress and send logs
> **Check SSM Logs on Windows Server, through search type:**            
> **`%PROGRAMDATA%\Amazon\SSM\Logs\`**
> 
> **Copy logs to desktop:**             
> **Copy-Item -Path "C:\ProgramData\Amazon\SSM\Logs" -Destination "$env:USERPROFILE\Desktop\Logs" -Recurse**
> 
> **Compress the logs:**                    
> **Compress-Archive -Path "Logs" -DestinationPath "Logs.zip"**
>
> **Now you can copy the logs from EC2 to S3 bucket (must have access to the bucket):**
> **aws s3 cp Logs.zip s3://shared-bucket/logs.zip**
> 
> **Download and install the EC2Rescue tool:**
> **[EC2 Rescue Tool](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/ec2rw-gui.html#ec2rescue-active)**
> 
> **Open the EC2Rescue for Windows Server application and accept the license agreement.**
> **Follow the steps**
> 
> **Then you can copy the logs from EC2 to S3 bucket (must have access to the bucket):**
> **aws s3 cp Logs.zip s3://shared-bucket/logs.zip**


### Userdata example
```shell
<powershell>
$dir = $env:TEMP + "\ssm"
New-Item -ItemType directory -Path $dir -Force
cd $dir
(New-Object System.Net.WebClient).DownloadFile("https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/windows_amd64/AmazonSSMAgentSetup.exe", $dir + "\AmazonSSMAgentSetup.exe")
Start-Process .\AmazonSSMAgentSetup.exe -ArgumentList @("/q", "/log", "install.log") -Wait
</powershell>

# This line makes it possible that the userdata script is executed after a reboot.
<persist>true</persist>
```

### Userdata example with the Crowdstrike installer
```shell
<powershell>$dir = $env:TEMP + "ssm"
New-Item -ItemType directory -Path $dir -Force
cd $dir
(New-Object System.Net.WebClient).DownloadFile("https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/windows_amd64/AmazonSSMAgentSetup.exe", $dir + "AmazonSSMAgentSetup.exe")
Start-Process .AmazonSSMAgentSetup.exe -ArgumentList @("/q", "/log", "install.log") -Wait
msiexec.exe /i https://awscli.amazonaws.com/AWSCLIV2.msi /qn
aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/windows/WindowsSensor.LionLanner.exe .
powershell .\WindowsSensor.LionLanner.exe /install /quiet /norestart CID="<YOUR_CROWDSTRIKE_CID>"</powershell>
<persist>true</persist>
```


### Install PowerShell Module to get .NET version info
```shell
Install-Module -Name DotNetVersionLister -Scope CurrentUser #-Force
```
```shell
# Example use:
Get-STDotNetVersion
```


**The following example uses PowerShell to check the value of the Release entry in the registry to find the versions of .NET Framework 4.5-4.8.1 that are installed:**      
```shell
$release = Get-ItemPropertyValue -LiteralPath 'HKLM:SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -Name Release
switch ($release) {
    { $_ -ge 533320 } { $version = '4.8.1 or later'; break }
    { $_ -ge 528040 } { $version = '4.8'; break }
    { $_ -ge 461808 } { $version = '4.7.2'; break }
    { $_ -ge 461308 } { $version = '4.7.1'; break }
    { $_ -ge 460798 } { $version = '4.7'; break }
    { $_ -ge 394802 } { $version = '4.6.2'; break }
    { $_ -ge 394254 } { $version = '4.6.1'; break }
    { $_ -ge 393295 } { $version = '4.6'; break }
    { $_ -ge 379893 } { $version = '4.5.2'; break }
    { $_ -ge 378675 } { $version = '4.5.1'; break }
    { $_ -ge 378389 } { $version = '4.5'; break }
    default { $version = $null; break }
}

if ($version) {
    Write-Host -Object ".NET Framework Version: $version"
} else {
    Write-Host -Object '.NET Framework Version 4.5 or later is not detected.'
}
```

### .NET in the registry
```shell
Get-ItemProperty -path 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full'         
```

> **.NET Framework Repair Tool:**
> 
> **Note: The current version of the tool supports repairing the .NET Framework 4.8, 4.7.2, 4.7.1, 4.7, 4.6.2, 4.6.1, 4.6, 4.5.2, 4.5.1, 4.5, 4.0 and 3.5 SP1 (includes .NET 3.0 SP2 and .NET 2.0 SP2).**           
> **[.NET Framework Repair Tool](https://download.microsoft.com/download/2/B/D/2BDE5459-2225-48B8-830C-AE19CAF038F1/NetFxRepairTool.exe)
> 
> **`Start-BitsTransfer -Source "https://download.microsoft.com/download/2/B/D/2BDE5459-2225-48B8-830C-AE19CAF038F1/NetFxRepairTool.exe" -Destination "$env:USERPROFILE\Desktop\NetFxRepairTool.exe"`**

### .NET 4.8.1 Offline Installer
> **[.NET 4.8.1 NDP481-x86-x64-AllOS-ENU.exe](https://dotnet.microsoft.com/en-us/download/dotnet-framework/thank-you/net481-offline-installer)**                


### S3 Copy, transfer and file compress examples
> `aws s3 cp FixDotNet20240325212757544.cab.zip s3://shared-csa-lvk-nl-ora-lvknlgenericbucket/FixDotNet20240325212757544.cab.zip`
>
> `Compress-Archive -Path "$env:USERPROFILE\Desktop\FixDotNet20240325212757544.cab" -DestinationPath "$env:USERPROFILE\Desktop\FixDotNet20240325212757544.cab.zip"`
>
> `Start-BitsTransfer -Source "https://download.microsoft.com/download/2/B/D/2BDE5459-2225-48B8-830C-AE19CAF038F1/NetFxRepairTool.exe" -Destination "$env:USERPROFILE\Desktop\NetFxRepairTool.exe"`

	
### Copy to desktop with PowerShell
> `Copy-Item -Path "C:\Users\ADMINI~1\AppData\Local\Temp\2\dd_SetupUtility.txt" -Destination "$env:USERPROFILE\Desktop\dd_SetupUtility.txt"`

### Get the latest Crowdstrike installer from the S3 Bucket
> `aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/windows/WindowsSensor.LionLanner.exe .`

### Install the latest Crowdstrike installer
> `.\WindowsSensor.LionLanner.exe /install /quiet /norestart CID="<YOUR_CROWDSTRIKE_CID>"`

### Check Crowdstrike version
> `"C:\Program Files\CrowdStrike\SSensorSettings.exe" --version`
