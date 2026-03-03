# Function to fetch public IP from different sources
function Get-PublicIP {
    $urls = @(
        "http://169.254.169.254/latest/meta-data/public-ipv4",
        "https://api64.ipify.org",
        "https://ifconfig.me",
        "https://ipinfo.io/ip"
    )

    foreach ($url in $urls) {
        try {
            $ip = Invoke-RestMethod -Uri $url -TimeoutSec 3 -ErrorAction Stop
            if ($ip -match '^\d+\.\d+\.\d+\.\d+$') {
                return $ip
            }
        } catch {
            continue
        }
    }

    return $null
}

# Fetch public IP
$publicIP = Get-PublicIP

# Display result
if ($publicIP) {
    Write-Output "$publicIP"
} else {
    Write-Output "Public IP: Not Found (IMDS Disabled, No Public IP, or Network Issue)"
}
