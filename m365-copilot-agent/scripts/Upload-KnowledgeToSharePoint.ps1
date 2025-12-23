# Upload-KnowledgeToSharePoint.ps1
# Helper script for uploading pattern knowledge files to SharePoint
#
# Due to Entra ID authentication requirements in corporate Microsoft tenants,
# this script provides guidance and opens the required locations.

param(
    [string]$SiteUrl = "https://microsoft.sharepoint.com/teams/CopilotPatterns",
    [string]$LocalKnowledgePath = "$PSScriptRoot\..\src\knowledge"
)

Write-Host @"

================================================================================
  SHAREPOINT UPLOAD - MANUAL STEPS
================================================================================

Due to Entra ID authentication requirements in corporate Microsoft tenants,
please upload files manually:

1. OPEN SharePoint:
   $SiteUrl

2. NAVIGATE to:
   Shared Documents

3. CREATE folder structure:
   patterns/foundational

4. DRAG-DROP these files:
   $LocalKnowledgePath\patterns\foundational\

Files to upload:
"@ -ForegroundColor Cyan

# List files to upload
$foundationalPath = Join-Path $LocalKnowledgePath "patterns\foundational"
if (Test-Path $foundationalPath) {
    Get-ChildItem -Path $foundationalPath -File | ForEach-Object {
        Write-Host "   - $($_.Name)" -ForegroundColor Yellow
    }
} else {
    Write-Host "   (path not found: $foundationalPath)" -ForegroundColor Red
}

Write-Host @"

================================================================================
After upload, run: Teams Toolkit: Provision in VS Code
================================================================================

"@ -ForegroundColor Cyan

# Open SharePoint in browser
$openBrowser = Read-Host "Open SharePoint in browser now? (Y/n)"
if ($openBrowser -ne 'n') {
    Start-Process $SiteUrl
}

# Open local folder
$openFolder = Read-Host "Open local files folder? (Y/n)"
if ($openFolder -ne 'n') {
    Start-Process $foundationalPath
}
