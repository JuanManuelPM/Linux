# Linux Portable terminal UI. Presentation only: no disk writes or partition changes.
$themeName = if ($env:LINUX_PORTABLE_THEME) { $env:LINUX_PORTABLE_THEME } else { 'default' }
$themePath = Join-Path (Join-Path $PSScriptRoot 'themes') ($themeName + '.psd1')
if (-not (Test-Path -LiteralPath $themePath)) { $themePath = Join-Path (Join-Path $PSScriptRoot 'themes') 'default.psd1' }
$script:LPUI = Import-PowerShellDataFile -Path $themePath
function Write-LPBanner {
    Clear-Host
    $c=$script:LPUI.Accent
    Write-Host ''
    Write-Host '  ██╗     ██╗███╗   ██╗██╗   ██╗██╗  ██╗' -ForegroundColor $c
    Write-Host '  ██║     ██║████╗  ██║██║   ██║╚██╗██╔╝' -ForegroundColor $c
    Write-Host '  ██║     ██║██╔██╗ ██║██║   ██║ ╚███╔╝ ' -ForegroundColor $c
    Write-Host '  ██║     ██║██║╚██╗██║██║   ██║ ██╔██╗ ' -ForegroundColor $c
    Write-Host '  ███████╗██║██║ ╚████║╚██████╔╝██╔╝ ██╗' -ForegroundColor $c
    Write-Host '  ╚══════╝╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚═╝  ╚═╝' -ForegroundColor $c
    Write-Host '             PORTABLE SYSTEM / USB PREPARER' -ForegroundColor White
    Write-Host ('  '+('─'*54)) -ForegroundColor DarkGray
}
function Write-LPSection([string]$Title) {
    Write-Host ''
    Write-Host ("  > {0}" -f $Title) -ForegroundColor $script:LPUI.Accent
    Write-Host ('  '+('─'*54)) -ForegroundColor DarkGray
}
function Write-LPProgress([string]$Label,[int]$Percent) {
    $p=[Math]::Max(0,[Math]::Min(100,$Percent)); $n=[int][Math]::Floor($p/4)
    $bar=('█'*$n)+('░'*(25-$n))
    Write-Host ("  {0,-19} [{1}] {2,3}%" -f $Label,$bar,$p) -ForegroundColor Cyan
}
function Get-LPBar([double]$Used,[double]$Total,[int]$Width=22) {
    if($Total -le 0){return ('?'*$Width)}
    $n=[Math]::Max(0,[Math]::Min($Width,[int][Math]::Round(($Used/$Total)*$Width)))
    return ('█'*$n)+('░'*($Width-$n))
}
function Show-LPSystem {
    Write-LPSection 'SYSTEM STATUS'
    $cpu=Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue | Select-Object -First 1
    $os=Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
    $total=if($os){[double]$os.TotalVisibleMemorySize*1KB}else{0}
    $free=if($os){[double]$os.FreePhysicalMemory*1KB}else{0}; $used=[Math]::Max(0,$total-$free)
    Write-Host ("  HOST   {0} / {1}" -f $env:COMPUTERNAME,[Environment]::OSVersion.VersionString) -ForegroundColor Gray
    Write-Host ("  CPU    {0}" -f $(if($cpu){$cpu.Name.Trim()}else{'No disponible'})) -ForegroundColor Gray
    if($total -gt 0){Write-LPProgress 'MEMORY' ([int](100*$used/$total)); Write-Host ("         {0:N1} / {1:N1} GB en uso" -f ($used/1GB),($total/1GB)) -ForegroundColor DarkGray}
}
function Show-LPDisks {
    Write-LPSection 'DISCOS DETECTADOS (solo lectura)'
    $all=@(Get-Disk -ErrorAction Stop | Sort-Object Size -Descending)
    foreach($d in $all){
        $gb=[Math]::Round($d.Size/1GB,1); $serial=([string]$d.SerialNumber).Trim()
        if(-not $serial){$serial='SIN SERIAL'}
        $parts=@(Get-Partition -DiskNumber $d.Number -ErrorAction SilentlyContinue)
        $volumes=@($parts | Get-Volume -ErrorAction SilentlyContinue)
        $used=0.0; $capacity=0.0; $osNames=@()
        foreach($v in $volumes){
            if($null -ne $v.Size -and $null -ne $v.SizeRemaining){$capacity += [double]$v.Size; $used += [double]($v.Size-$v.SizeRemaining)}
            if([string]$v.FileSystemLabel -match 'Windows|System|Recovery'){$osNames+='Windows/Recovery'}
            if([string]$v.FileSystemLabel -match 'Debian|Ubuntu|Linux'){$osNames+='Linux'}
        }
        $bar=if($capacity -gt 0){Get-LPBar $used $capacity}else{Get-LPBar 0 $d.Size}
        $osText=if($osNames.Count){($osNames|Select-Object -Unique)-join ', '}else{'SO no identificado'}
        $protected=if($d.IsBoot -or $d.IsSystem){' [HOST/BOOT PROTEGIDO]'}else{''}
        Write-Host ''
        Write-Host ("  DISK {0}  {1}  {2} GB{3}" -f $d.Number,$d.BusType,$gb,$protected) -ForegroundColor $(if($d.IsBoot -or $d.IsSystem){'Yellow'}else{'White'})
        Write-Host ("  {0}" -f $d.FriendlyName) -ForegroundColor Gray
        Write-Host ("  SERIAL {0}" -f $serial) -ForegroundColor DarkGray
        Write-Host ("  [{0}] {1:N1} GB usados / {2:N1} GB visibles en volúmenes" -f $bar,($used/1GB),($capacity/1GB)) -ForegroundColor Cyan
        Write-Host ("  {0} particiones | {1}" -f $parts.Count,$osText) -ForegroundColor DarkGray
        foreach($v in $volumes){
            $drive=if($v.DriveLetter){"$($v.DriveLetter):"}else{'sin letra'}
            Write-Host ("    {0,-8} {1,-16} {2,-10} libre {3:N1} GB" -f $drive,$v.FileSystemLabel,$v.FileSystem,($v.SizeRemaining/1GB)) -ForegroundColor DarkGray
        }
    }
    Write-Host ''
    Write-Host '  NOTA: libre dentro de NTFS NO es espacio sin asignar.' -ForegroundColor Yellow
    Write-Host '  Este inventario no autoriza ni ejecuta cambios en discos internos.' -ForegroundColor DarkGray
}
function Write-LPStatus([string]$Message,[ValidateSet('Good','Warn','Bad','Info')][string]$Kind='Info') {
    $color=switch($Kind){Good{'Green'} Warn{'Yellow'} Bad{'Red'} default{'Cyan'}}
    Write-Host ("  [{0}] {1}" -f $Kind.ToUpper(),$Message) -ForegroundColor $color
}
