###############################################################################
#                 POWERSHELL - SCRIPTS AUTOMATISÉS AVANCÉS
#        Administration Windows - Réseau - Sécurité - Maintenance
###############################################################################

###############################################################################
# 1. JOURNALISATION (LOGGING)
###############################################################################

$LogFile = "C:\Logs\maintenance.log"

if (!(Test-Path "C:\Logs")) {
    New-Item -ItemType Directory -Path "C:\Logs" | Out-Null
}

Add-Content $LogFile "====================================================="
Add-Content $LogFile "Début : $(Get-Date)"
Add-Content $LogFile "====================================================="

###############################################################################
# 2. CRÉATION D'UNE SAUVEGARDE DATÉE
###############################################################################

$Source = "C:\Users\Public\Documents"
$Date = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$Destination = "D:\Backups\$Date"

if (!(Test-Path $Destination)) {
    New-Item -ItemType Directory -Path $Destination | Out-Null
}

Copy-Item "$Source\*" $Destination -Recurse -Force

Add-Content $LogFile "Sauvegarde effectuée."

###############################################################################
# 3. SUPPRESSION DES FICHIERS TEMPORAIRES
###############################################################################

Remove-Item "$env:TEMP\*" `
    -Recurse `
    -Force `
    -ErrorAction SilentlyContinue

Add-Content $LogFile "Nettoyage TEMP terminé."

###############################################################################
# 4. SUPPRESSION DES LOGS DE PLUS DE 30 JOURS
###############################################################################

Get-ChildItem "C:\Logs" -File |
Where-Object {
    $_.LastWriteTime -lt (Get-Date).AddDays(-30)
} |
Remove-Item -Force

###############################################################################
# 5. REDÉMARRAGE AUTOMATIQUE D'UN SERVICE ARRÊTÉ
###############################################################################

$Services = @(
"Spooler",
"W32Time",
"LanmanServer"
)

foreach($Service in $Services){

    $Etat = Get-Service $Service

    if($Etat.Status -ne "Running"){

        Start-Service $Service

        Add-Content $LogFile "$Service redémarré."

    }

}

###############################################################################
# 6. INVENTAIRE DES PROCESSUS
###############################################################################

Get-Process |
Sort-Object CPU -Descending |
Select-Object `
Name,
Id,
CPU,
WorkingSet |
Export-Csv `
"C:\Rapports\Processus.csv" `
-NoTypeInformation

###############################################################################
# 7. INVENTAIRE DES SERVICES
###############################################################################

Get-Service |
Sort-Object DisplayName |
Export-Csv `
"C:\Rapports\Services.csv" `
-NoTypeInformation

###############################################################################
# 8. INVENTAIRE DES UTILISATEURS
###############################################################################

Get-LocalUser |
Export-Csv `
"C:\Rapports\Utilisateurs.csv" `
-NoTypeInformation

###############################################################################
# 9. INVENTAIRE DES GROUPES
###############################################################################

Get-LocalGroup |
Export-Csv `
"C:\Rapports\Groupes.csv" `
-NoTypeInformation

###############################################################################
# 10. INVENTAIRE DES DISQUES
###############################################################################

Get-Volume |
Export-Csv `
"C:\Rapports\Volumes.csv" `
-NoTypeInformation

###############################################################################
# 11. SURVEILLANCE DE L'ESPACE DISQUE
###############################################################################

Get-PSDrive -PSProvider FileSystem |
ForEach-Object{

    $Libre = [math]::Round($_.Free/1GB,2)

    if($Libre -lt 15){

        Add-Content $LogFile "Alerte : Disque $($_.Name) presque plein."

    }

}

###############################################################################
# 12. TEST DE CONNECTIVITÉ INTERNET
###############################################################################

$Sites = @(
"8.8.8.8",
"1.1.1.1",
"microsoft.com",
"github.com"
)

foreach($Site in $Sites){

    if(Test-Connection $Site -Count 2 -Quiet){

        Add-Content $LogFile "$Site OK"

    }

    else{

        Add-Content $LogFile "$Site ECHEC"

    }

}

###############################################################################
# 13. EXPORT DE LA CONFIGURATION RÉSEAU
###############################################################################

ipconfig /all |
Out-File "C:\Rapports\Configuration_Reseau.txt"

###############################################################################
# 14. EXPORT DES CONNEXIONS TCP
###############################################################################

Get-NetTCPConnection |
Export-Csv `
"C:\Rapports\TCP.csv" `
-NoTypeInformation

###############################################################################
# 15. EXPORT DES ÉVÉNEMENTS SYSTÈME
###############################################################################

Get-EventLog `
-LogName System `
-Newest 500 |
Export-Csv `
"C:\Rapports\Event_System.csv" `
-NoTypeInformation

###############################################################################
# 16. EXPORT DES ÉVÉNEMENTS DE SÉCURITÉ
###############################################################################

Get-EventLog `
-LogName Security `
-Newest 200 |
Export-Csv `
"C:\Rapports\Security.csv" `
-NoTypeInformation

###############################################################################
# 17. LISTE DES LOGICIELS INSTALLÉS
###############################################################################

Get-ItemProperty `
HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* |
Select-Object `
DisplayName,
DisplayVersion,
Publisher |
Export-Csv `
"C:\Rapports\Logiciels.csv" `
-NoTypeInformation

###############################################################################
# 18. GÉNÉRATION D'UN RAPPORT HTML
###############################################################################

Get-ComputerInfo |
ConvertTo-Html `
-Title "Rapport Système" |
Out-File `
"C:\Rapports\Rapport_Systeme.html"

###############################################################################
# 19. COMPRESSION DES RAPPORTS
###############################################################################

Compress-Archive `
-Path "C:\Rapports\*" `
-DestinationPath "C:\Rapports.zip" `
-Force

###############################################################################
# 20. CRÉATION AUTOMATIQUE D'UN DOSSIER MENSUEL
###############################################################################

$Mois = Get-Date -Format "yyyy-MM"

New-Item `
-ItemType Directory `
-Force `
-Path "D:\Archives\$Mois"

###############################################################################
# 21. COPIE DES RAPPORTS VERS L'ARCHIVE
###############################################################################

Copy-Item `
"C:\Rapports\*" `
"D:\Archives\$Mois" `
-Recurse `
-Force

###############################################################################
# 22. SURVEILLANCE DE L'UTILISATION CPU
###############################################################################

Get-Process |
Where-Object {
    $_.CPU -gt 100
} |
Sort-Object CPU -Descending

###############################################################################
# 23. CRÉATION D'UNE LISTE DES DOSSIERS VIDES
###############################################################################

Get-ChildItem `
"C:\" `
-Recurse `
-Directory `
-ErrorAction SilentlyContinue |
Where-Object {
    (Get-ChildItem $_.FullName).Count -eq 0
} |
Export-Csv `
"C:\Rapports\DossiersVides.csv" `
-NoTypeInformation

###############################################################################
# 24. DÉTECTION DES FICHIERS DE PLUS DE 1 GO
###############################################################################

Get-ChildItem `
"C:\" `
-Recurse `
-File `
-ErrorAction SilentlyContinue |
Where-Object {
    $_.Length -gt 1GB
} |
Export-Csv `
"C:\Rapports\GrosFichiers.csv" `
-NoTypeInformation

###############################################################################
# 25. SURVEILLANCE DE LA MÉMOIRE
###############################################################################

Get-CimInstance Win32_OperatingSystem |
Select-Object `
@{Name="RAM Libre (Mo)";Expression={[math]::Round($_.FreePhysicalMemory/1024,2)}},
@{Name="RAM Totale (Mo)";Expression={[math]::Round($_.TotalVisibleMemorySize/1024,2)}}

###############################################################################
# 26. VÉRIFICATION DES MISES À JOUR WINDOWS (si le module est installé)
###############################################################################

# Get-WindowsUpdate

###############################################################################
# 27. CRÉATION D'UN POINT DE RESTAURATION
###############################################################################

# Checkpoint-Computer `
# -Description "AvantMaintenance"

###############################################################################
# 28. ARRÊT DES PROCESSUS CONSOMMANT PLUS DE 2 GO
###############################################################################

Get-Process |
Where-Object {
    $_.WorkingSet -gt 2GB
} |
Stop-Process -Force

###############################################################################
# 29. RAPPORT DES TÂCHES PLANIFIÉES
###############################################################################

Get-ScheduledTask |
Export-Csv `
"C:\Rapports\TachesPlanifiees.csv" `
-NoTypeInformation

###############################################################################
# 30. FIN DU SCRIPT
###############################################################################

Add-Content $LogFile "Fin : $(Get-Date)"
Add-Content $LogFile "Maintenance terminée avec succès."
Add-Content $LogFile "====================================================="

Write-Host ""
Write-Host "=============================================="
Write-Host " MAINTENANCE AUTOMATISÉE TERMINÉE AVEC SUCCÈS "
Write-Host "=============================================="
Write-Host ""