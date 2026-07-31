Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$threshold = 80

$form = New-Object System.Windows.Forms.Form
$form.Text = "Battery Guard"
$form.FormBorderStyle = 'FixedToolWindow'
$form.TopMost = $true
$form.ShowInTaskbar = $false
$form.StartPosition = 'Manual'
$form.Size = New-Object System.Drawing.Size(320, 90)
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$form.Location = New-Object System.Drawing.Point(($screen.Width - 340), 20)
$form.BackColor = [System.Drawing.Color]::FromArgb(255, 235, 59)

$label = New-Object System.Windows.Forms.Label
$label.Text = "Battery is 80%+ and still charging.`nUnplug the charger."
$label.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$label.AutoSize = $false
$label.Dock = 'Fill'
$label.TextAlign = 'MiddleCenter'
$form.Controls.Add($label)

# Clicking X just hides it - it reappears on the next check if still charging above threshold
$form.Add_FormClosing({
    param($sender, $e)
    $e.Cancel = $true
    $form.Hide()
})

$form.Hide()

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 5000
$timer.Add_Tick({
    $status = [System.Windows.Forms.SystemInformation]::PowerStatus
    $plugged = $status.PowerLineStatus -eq 'Online'
    $percent = [int]($status.BatteryLifePercent * 100)

    if ($plugged -and $percent -ge $threshold) {
        if (-not $form.Visible) { $form.Show() }
        $label.Text = "Battery is $percent%. Unplug the charger."
        $form.TopMost = $true
        $form.BringToFront()
    } else {
        if ($form.Visible) { $form.Hide() }
    }
})
$timer.Start()

[System.Windows.Forms.Application]::Run()
